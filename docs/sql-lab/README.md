# SQL 方言实验室

在同一份风控数据上，对比练习 **SQLite / MySQL / Oracle / HiveSQL / SparkSQL / PySpark** 六种 SQL 写法。

## 环境清单（2026-12-20 实测）

| 引擎 | 状态 | 位置 | 端口/模式 | 练习入口 |
|---|---|---|---|---|
| SQLite 3.45.2 | ✅ 可用 | `D:\sqlite\sqlite3.exe` | 文件数据库 | `D:\sqlite\risk_demo.db` |
| MySQL 8.0.28 | ✅ 可用 | `D:\mysql8\mysql-8.0.28-winx64\` | localhost:3306 | risk_graph 库 |
| Oracle 11g | ✅ 可用 | 本机服务 | localhost:1521/orcl | SCOTT/123456 |
| Spark 3.3.2 | ✅ 可用 | `D:\spark\spark-3.3.2-bin-hadoop3\` | local[*] | spark-sql / pyspark |
| PySpark | ✅ 可用 | Python 3.10 + pandas/pyarrow | local[*] | `run-pyspark.bat` 一键运行 |

## 硬件评估（本机）

- CPU：AMD Ryzen 7 8845HS，8 核 16 线程
- 内存：24GB（实测可用约 11GB）
- 结论：**Spark 本地模式完全够用**，不必换台式机。
  - `local[*]` 默认吃 1GB 左右，调大 `spark.driver.memory 4g` 也远低于可用内存。
  - 真要搭 Hadoop+Hive+YARN 伪分布式集群（多守护进程，8-12GB）才需要考虑台式机（32GB）。

## 文件说明

- `sqlite_demo.sql` —— SQLite 建表与查询（含 SQLite 特有语法）
- `hive_demo.sql` —— HiveSQL 语法（在 Spark 的 Hive 兼容模式下运行）
- `sparksql_demo.sql` —— SparkSQL 语法（spark-sql CLI 直接跑）
- `pyspark_demo.py` —— PySpark DataFrame API + SparkSQL
- `layered_etl.py` —— ODS→DWD→DWS 分层转换（SQL 字符串写法，已实测跑通）
- `run-pyspark.bat` —— 一键运行（可传脚本路径参数）
- `start-thriftserver.bat` —— 启动 Spark ThriftServer，供 DBeaver 连接
- `DBeaver连接Spark与SQL调用方式.md` —— 回答 DBeaver 连 Spark / SQL 怎么写 / 表存哪里 / 分层转换
- `虚拟机与连接FAQ.md` —— 虚拟机 vmrun 控制 / 内存占用 / Hive 账号密码 / Oracle 乱码解决
- `DBeaver连接Hive修复指南.md` —— 连不上 Hive 的两大原因 + 正确驱动配置步骤
- `SQLite连接与Hive建表排错.md` —— SQLite 连 DBeaver（无端口/无鉴权）+ Hive CREATE TABLE 报 Shell$ExitCodeException 的根因与修复
- `check-hive.bat` —— Hive 连接自检（端口/驱动/历史报错）
- `vm-control.bat` —— 双击菜单控制 CentOS 虚拟机开关机
- `syntax_compare.md` —— 六种方言关键语法对比表
- `环境配置说明.md` —— 完整环境 + 7 个踩坑记录

## 快速开始

### SQLite
```bash
cd D:\sqlite
sqlite3 risk_demo.db < D:\risk-graph-lab\docs\sql-lab\sqlite_demo.sql
```

### SparkSQL（spark-sql CLI）
```bash
cd D:\spark\spark-3.3.2-bin-hadoop3
bin\spark-sql --local-master 'local[*]' -f D:\risk-graph-lab\docs\sql-lab\sparksql_demo.sql
```

### PySpark（一键运行）
双击 `docs\sql-lab\run-pyspark.bat` 即可（内部已配好 Python 3.10 + Spark 环境变量）。
注意：必须用 Python 3.10，Python 3.13/3.12 与 Spark 3.3.2 不兼容，详见 `环境配置说明.md`。

### 分层转换（ODS→DWD→DWS）
双击 `run-pyspark.bat` 后，把脚本路径换成本文件；或命令行运行：
```
run-pyspark.bat docs\sql-lab\layered_etl.py
```
产出 Parquet 到 `D:\risk-graph-lab\data\warehouse\`，全程不需要 HDFS。

### DBeaver 连 Spark
双击 `start-thriftserver.bat`（保持窗口打开），DBeaver 新建 Apache Hive 连接 `127.0.0.1:10001`。
注意端口 10001：默认 10000 被本机 Oracle 的 emagent 占用了。
