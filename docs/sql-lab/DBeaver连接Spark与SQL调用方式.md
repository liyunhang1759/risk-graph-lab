# DBeaver 连 Spark 吗？HiveSQL / SparkSQL 到底怎么写？

> 这篇回答三个高频困惑：
> 1. Spark 是 JVM 进程，DBeaver 能不能连？
> 2. HiveSQL / SparkSQL 是不是就是在 py/java 程序里写一段 SQL 字符串？
> 3. 表存哪里？本地没 HDFS 怎么办？层间转换脚本怎么写？

---

## 一、DBeaver 能不能连 Spark？

### 结论：普通 SparkSQL 连不上，但开启 ThriftServer 后就能连

要理解这件事，先分清 Spark 的两种"形态"：

| 形态 | 是什么 | DBeaver 能连吗 |
|---|---|---|
| **spark-sql CLI / pyspark 脚本 / spark-submit** | 一个一次性 JVM 进程，跑完就退出，没有网络服务端口 | ❌ 不能 |
| **Spark ThriftServer** | 常驻 JVM 服务，监听 10000 端口，说 HiveServer2 协议（JDBC/ODBC） | ✅ 能 |

你之前跑的 `spark-sql`、`pyspark_demo.py`、`layered_etl.py` 都属于第一种——它们是**计算程序**，不是数据库服务，所以 DBeaver 找不到它们。这跟"是不是 JVM 进程"无关，关键在于**有没有开一个大家约定的网络端口**。

### 让 DBeaver 连上 Spark 的两步

**第 1 步：启动 ThriftServer**（本机 Spark 自带，无需额外安装）

**直接双击 `docs\sql-lab\start-thriftserver.bat`** 即可（已实测跑通）。它等价于：

```bat
cd D:\spark\spark-3.3.2-bin-hadoop3
set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202
set HADOOP_HOME=D:\hadoop
set PATH=D:\hadoop\bin;%PATH%
bin\spark-submit.cmd --class org.apache.spark.sql.hive.thriftserver.HiveThriftServer2 ^
  --master local[2] --conf spark.driver.memory=1g ^
  --conf spark.hadoop.hive.server2.thrift.port=10001 ^
  --conf spark.hadoop.hive.server2.thrift.bind.host=127.0.0.1
```

> ⚠️ 端口用 **10001** 而不是默认的 10000：你的机器上 Oracle 的 `emagent.exe` 已经占用了 10000。
> 注意：ThriftServer 是常驻服务，这个窗口要一直开着；关掉它，DBeaver 就断开了。
> 已用 Hive JDBC 实测：`jdbc:hive2://127.0.0.1:10001/default` 连接成功，`SELECT` 和聚合查询都正常——DBeaver 走的就是这个协议。

**第 2 步：DBeaver 新建连接**

- 连接类型选 **Apache Hive**（Spark ThriftServer 兼容 HiveServer2 协议）
- 主机 `127.0.0.1`，端口 `10001`
- 驱动用 DBeaver 自带的 Hive 驱动即可（本机 Spark 的 `jars/` 里也有 `hive-jdbc-2.3.9.jar`）
- 用户/密码随便填（本地模式不校验）
- 测试连接 → 就能在 DBeaver 里写 SQL 查 Spark 了

### 但要提醒你一句

DBeaver 连 Spark **适合临时探索数据**，真正做项目时 SparkSQL 的主战场还是写在程序里（下面第二节）。原因：
- ThriftServer 是单会话共享的 SparkContext，多用户互相影响；
- 生产上是 `spark-submit` 提交作业，DBeaver 这种交互式工具不在链路里。

---

## 二、HiveSQL / SparkSQL 的本质：程序里的一段 SQL 字符串

你的理解**基本完全正确**。写法就是这样：

```python
sql = """
    SELECT col1, col2
    FROM some_table
    WHERE dt = '20261220'
    GROUP BY col1, col2
"""
df = spark.sql(sql)      # 这一行把 SQL 交给 Spark 执行，返回 DataFrame
```

在 Java/Scala 里对应的是：

```java
Dataset<Row> df = spark.sql("SELECT col1, col2 FROM some_table WHERE dt='20261220'");
```

### 需要理清的三个概念

1. **SparkSQL 不是一种独立的"软件"**，它是 Spark 引擎里的一个模块。你写 `spark.sql("...")`，就是在调用这个模块。
2. **HiveSQL 是 SQL 方言**（语法规则），Spark 开启 Hive 支持后（`SparkSession.builder().enableHiveSupport()`）就能解析 HiveSQL 语法——包括分区、桶、Hive 函数等。所以"用 HiveSQL 语法"和"用 Spark 引擎执行"是两件事，可以组合。
3. **SQL 字符串只是"计算逻辑"，不是全部**。一个完整的作业还需要：从哪读、往哪写、怎么调度。这就是下面第三节的"层间转换"。

### 常见的三种组织方式（都在程序里）

| 方式 | 写法 | 适用 |
|---|---|---|
| SQL 直接内嵌 | `spark.sql("SELECT ...")` | 简单查询、快速验证 |
| SQL 存成 `.sql` 文件 | Python 读入文件内容再 `spark.sql(sql_text)` | SQL 较长、要版本管理 |
| 框架式（你的写法） | 字典/配置里定义 `"spark_sql": """..."""` | 多步骤 ETL、可配置化 |

你说的这种：

```python
"spark_sql" = """select col1,col2 from table where col3='20261220' group by col1,col2"""
```

本质就是第三种——把 SQL 当作**配置项/参数**存起来，程序读取后调用。正规写法是字典：

```python
steps = {
    "dwd_transaction": """
        SELECT tx_id, src_id, dst_id, amount, dt
        FROM ods_transaction
        WHERE dt = '20261220'
    """,
    "dws_summary": """
        SELECT src_id, SUM(amount) AS total
        FROM dwd_transaction GROUP BY src_id
    """,
}
for name, sql in steps.items():
    df = spark.sql(sql)
    df.write.mode("overwrite").parquet(BASE + "/" + name)
```

`docs/sql-lab/layered_etl.py` 就是这套思路的完整可运行版本（已实测跑通）。

---

## 三、表存哪里？没有 HDFS 怎么办？

### 结论：本地开发完全不需要 HDFS，用本地路径 + Parquet 即可

HDFS 只是"分布式文件存储"的一种选择。Spark 读写数据时，路径的**协议头**决定存哪里：

| 路径写法 | 存到哪里 | 需要什么 |
|---|---|---|
| `file:///D:/data/ods/table` | **本地磁盘** | 什么都没有，Windows 上需 winutils.exe |
| `hdfs://node1:9000/user/hive/warehouse/...` | HDFS 集群 | 要装 Hadoop 集群 |
| `jdbc:mysql://localhost:3306/db` | MySQL 表 | 要 MySQL JDBC 驱动 |
| `s3a://bucket/path` | 对象存储 | 要对应 connector |

本地开发就用第一种。你项目里已经落盘的示例：

```
D:\risk-graph-lab\data\warehouse\
├── ods\ods_transaction\     ← Parquet 文件
├── dwd\dwd_transaction\
└── dws\dws_account_summary\
```

### "表"到底是什么？

在 Spark 里，一张表 = **一个路径下的一组 Parquet 文件 + 一个表名（视图）**。

```python
# 落盘 = 建表
df.write.mode("overwrite").parquet("file:///D:/data/ods/table")

# 读回 + 起个表名，之后就能用 SQL 查
spark.read.parquet("file:///D:/data/ods/table").createOrReplaceTempView("ods_table")
spark.sql("SELECT * FROM ods_table WHERE ...")
```

这就是层间转换的骨架：**上一层写入路径 → 注册成视图 → 下一层 SQL 查询它 → 再写入新路径**。

---

## 四、层间转换脚本怎么写（ODS → DWD → DWS）

数据仓分层是约定俗成的"加工流水线"：

| 层 | 全称 | 干什么 | 你项目里的例子 |
|---|---|---|---|
| **ODS** | Operational Data Store | 贴源层，原样接入 | MySQL 交易流水原样落地 |
| **DWD** | Data Warehouse Detail | 明细层，清洗/标准化/打标 | 过滤当日、金额转 DECIMAL、大额标记 |
| **DWS** | Data Warehouse Summary | 汇总层，轻度聚合 | 按账户汇总交易笔数/金额 |
| **ADS** | Application Data Service | 应用层，直接给报表/图谱用 | 风险评分、图谱节点边表 |

完整可运行示例见 `layered_etl.py`，核心三段：

```python
# ODS：读 MySQL 原始数据 → 落本地 Parquet
ods_df = spark.read.format("jdbc").option("dbtable", "transaction_log").load()
ods_df.write.mode("overwrite").parquet(ODS_DIR + "/ods_transaction")

# DWD：SQL 清洗
spark.read.parquet(ODS_DIR + "/ods_transaction").createOrReplaceTempView("ods_transaction")
dwd_df = spark.sql("""
    SELECT tx_id, src_id, dst_id, amount, dt,
           CASE WHEN amount >= 50000 THEN 1 ELSE 0 END AS is_large
    FROM ods_transaction WHERE dt = '2026-12-20'
""")
dwd_df.write.mode("overwrite").parquet(DWD_DIR + "/dwd_transaction")

# DWS：SQL 聚合
spark.read.parquet(DWD_DIR + "/dwd_transaction").createOrReplaceTempView("dwd_transaction")
dws_df = spark.sql("""
    SELECT src_id, COUNT(*) AS cnt, SUM(amount) AS total
    FROM dwd_transaction GROUP BY src_id
""")
dws_df.write.mode("overwrite").parquet(DWS_DIR + "/dws_account_summary")
```

每加一层，就是"读上层 Parquet → 注册视图 → 写 SQL → 落新 Parquet"四步循环。这就是工业界 ETL 脚本的真实形态。

---

## 五、关于你 VM 里的 Hadoop / Azkaban

我查了 `D:\VMware\`——那是 **VMware Workstation 软件的安装目录**（bin、dll、ico 等），不是虚拟机文件所在地，里面没有 `.vmdk` 磁盘镜像。常见存放位置是：

- `C:\Users\lyunh\Documents\Virtual Machines\`
- 或你在 VMware 里"虚拟机 → 右键 → 打开文件所在位置"能看到真实路径

找到后，如果那台 Linux 里已经有 Hadoop + Azkaban，那它就是一套**伪分布式/集群环境**，跟本机的 Spark 本地模式是两套东西：

| 环境 | 用途 | 适合 |
|---|---|---|
| 本机 Spark 本地模式 | 快速写 SQL、练 PySpark、分层转换 | 日常学习、开发调试 |
| VM 里的 Hadoop + Azkaban | 真 HDFS、真 Hive、Azkaban 调度作业 | 想体验完整大数据链路、调度编排 |

建议：**日常练习用本机（快），想体验 Hive on YARN / Azkaban 调度时再开 VM**。两边不需要合并——同一套 SQL 代码，改一下读写路径协议（`file:///` → `hdfs://`）就能从本机搬到 VM 集群跑，这正是 Spark 的跨平台价值。

---

## 六、本机新增的工具（本次实测装好）

| 组件 | 位置 | 作用 |
|---|---|---|
| `winutils.exe` + `hadoop.dll` | `D:\hadoop\bin\` | Windows 上 Spark 写本地文件必需（Linux 不需要） |
| `layered_etl.py` | `docs\sql-lab\` | ODS→DWD→DWS 分层转换，已实测跑通 |
| `run-pyspark.bat` | `docs\sql-lab\` | 一键运行，支持传脚本路径参数 |

**踩坑记录**：Windows 上 `df.write.parquet()` 会报 `HADOOP_HOME and hadoop.home.dir are unset` 和 `NativeIO$Windows.access0` 两个错，都是因为缺 winutils/hadoop.dll——下载后设 `HADOOP_HOME=D:\hadoop` 并把它加进 PATH 即解决。
