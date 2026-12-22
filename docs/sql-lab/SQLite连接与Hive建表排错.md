# SQLite 连接 DBeaver & Hive 建表报错排错

> 记录时间：2026-12-21
> 两个问题：① SQLite 用 DBeaver 怎么连（驱动/端口/鉴权）② Hive 在 DBeaver 执行 CREATE TABLE 报 Shell$ExitCodeException

---

## 一、SQLite 用 DBeaver 连接

### 核心结论：SQLite 没有端口、没有账号密码

SQLite 和 MySQL/Oracle/Hive **本质不同**——它是**嵌入式文件数据库**，不是一个网络服务进程：

| 项目 | SQLite | MySQL/Oracle/Hive |
|---|---|---|
| 运行形态 | 一个 `.db` 文件 | 独立服务进程 + 监听端口 |
| 端口 | **无** | 3306 / 1521 / 10001 |
| 账号密码 | **无** | 需要 |
| 连接本质 | JDBC 直接读写本地文件 | JDBC over TCP |

JDBC URL 长这样：`jdbc:sqlite:D:/sqlite/risk_demo.db` —— URL 里就是**文件路径**，没有任何 host/port/user/password。

### DBeaver 连接步骤（不用装任何东西）

1. 新建连接 → 选 **SQLite**
2. 「路径 / Path」填数据库文件：`D:\sqlite\risk_demo.db`（点浏览选文件也行）
3. 直接点「测试连接」→ 通过

**驱动**：DBeaver 自带 `sqlite-jdbc-3.55.0.0.jar`（在 `AppData\Roaming\DBeaverData\drivers\maven\maven-central\org.xerial\`），首次连接会自动下载，**不需要手动配**。如果网络问题导致驱动没下下来，可用项目里的 `D:\risk-graph-lab\lib\sqlite-jdbc-3.45.2.0.jar`（已下载，13MB），在驱动的「库」标签里添加该文件即可。

> 本项目已实测：Java 用 `jdbc:sqlite:D:/sqlite/risk_demo.db` 无账号密码连接成功，能查出 account 表 4 行数据。

### 常见坑

- **路径用正斜杠或双反斜杠**：`D:/sqlite/risk_demo.db` 或 `D:\\sqlite\\risk_demo.db`，单反斜杠 `D:\sqlite\...` 里的 `\s` 可能被当转义。
- **文件不存在也能连上**：SQLite 会在指定路径自动创建空库（这是特性，不是错误）。想连已有库务必确认路径拼对。
- **单写者限制**：SQLite 同一时刻只允许一个写操作，DBeaver 里别开多个编辑窗口同时改同一张表。

---

## 二、Hive 建表报错 Shell$ExitCodeException 排错

### 你遇到的现象

在 DBeaver 连 ThriftServer（10001）执行：
```sql
CREATE TABLE IF NOT EXISTS psi_supplier (...) COMMENT '供应商表';
```
报错：
```
org.apache.hive.service.cli.HiveSQLException: Error running query:
org.apache.spark.sql.AnalysisException:
org.apache.hadoop.hive.ql.metadata.HiveException:
MetaException(message:Got exception: org.apache.hadoop.util.Shell$ExitCodeException)
  at org.apache.hadoop.hive.metastore.Warehouse.mkdirs(Warehouse.java:196)
```

### 根因（不是"模拟 JVM 不能建表"）

**ThriftServer 是真正的 Spark SQL 引擎，完全能建表**。报错跟"模拟"无关，是 **Windows 本地 Hadoop 工具链没配进 ThriftServer 的 JVM**：

1. 日志里有 `UnsatisfiedLinkError: org.apache.hadoop.io.nativeio.NativeIO$Windows.access0` —— Hadoop 3.3.2 的 native 方法需要 `hadoop.dll`，但 JVM 的 `java.library.path` 没指到 `D:\hadoop\bin`，找不到这个 dll。
2. 于是 Hadoop 回退到命令行方式（调 `winutils.exe`）建目录，但之前装的 winutils/hadoop.dll 是 **3.2.0 版**，与 Spark 内置的 **3.3.2**（`hadoop-client-api-3.3.2.jar`）**版本不匹配**，`chmod`/`mkdir` 返回非零退出码 → `Shell$ExitCodeException` → `Warehouse.mkdirs` 失败 → 建表失败。
3. 另外默认 warehouse 路径 `/user/hive/warehouse` 在 Windows 上是非法路径，也要改成合法本地路径。

### 修复（已实施并实测通过）

1. **升级 winutils 到 3.3.5**（与 Spark 3.3.2 同属 3.3.x，native API 兼容）：
   - 下载 `winutils.exe` + `hadoop.dll` 到 `D:\hadoop\bin\`（旧 3.2.0 备份在 `bak-3.2.0\`）
   - 来源：`https://raw.githubusercontent.com/cdarlint/winutils/master/hadoop-3.3.5/bin/`

2. **在 `D:\spark\spark-3.3.2-bin-hadoop3\conf\spark-defaults.conf` 加配置**：
   ```properties
   spark.driver.extraJavaOptions=-Dfile.encoding=UTF-8 -Djava.library.path=D:/hadoop/bin
   spark.executor.extraJavaOptions=-Dfile.encoding=UTF-8 -Djava.library.path=D:/hadoop/bin
   spark.hadoop.hive.metastore.warehouse.dir=file:///D:/spark/warehouse
   spark.sql.warehouse.dir=file:///D:/spark/warehouse
   ```
   > 注意：`-Djava.library.path` 含空格，**必须写在 spark-defaults.conf 里**，不要写在启动命令的 `--conf` 里（cmd 引号会把参数拆坏，报 `Unrecognized option: -Djava.library.path=...`）。

3. **重启 ThriftServer**：双击 `docs\sql-lab\start-thriftserver.bat`（脚本已同步简化，只保留端口参数）。

### 实测结果

重启后再次执行你那条 CREATE TABLE（默认路径）以及带 LOCATION 的版本，**两种都成功**：

```
【方式1】默认 warehouse 路径建表...  >>> 成功
【方式2】指定 location 建表...  >>> 成功
```

新日志里 `UnsatisfiedLinkError` 和 `Shell$ExitCodeException` 计数为 **0**。物理目录 `D:\spark\warehouse\psi_supplier_loc` 已生成，metastore 在 `D:\spark\spark-3.3.2-bin-hadoop3\metastore_db`。

### 回答你的两个判断题

**Q1：是不是因为本地只是模拟的 JVM spark + 模拟 thrift 端口，导致不能建表？**
> 不是。ThriftServer 是完整的 Spark SQL 引擎 + Hive Metastore，建表能力是真的。问题纯粹是 Windows 本地 Hadoop native 工具（winutils/hadoop.dll）版本不匹配 + java.library.path 没配。修好后建表完全正常。

**Q2：如果建表 location 指定到 /warehouse 路径呢？**
> 可以，而且这是绕过默认路径问题的办法之一。但要注意写法：
> - ✅ 正确：`LOCATION 'file:///D:/spark/warehouse/psi_supplier'`（Windows 本地绝对路径 + file:// 协议）
> - ❌ 错误：`LOCATION '/warehouse/psi_supplier'`（Linux 风格根路径，在 Windows 上会被解析到当前盘符根目录，可能没权限）
>
> 不过**光改 location 不够**——只要 winutils/hadoop.dll 版本不匹配，`Warehouse.mkdirs` 内部的 chmod 仍会失败。所以必须先把上面的工具链修好，location 才能正常工作。现在已修好，两种写法都能用。

### 建表后如何在 DBeaver 看到数据

ThriftServer 用 Hive Metastore 管理表，建的表在 DBeaver 里 `SHOW TABLES` 能看到。但如果数据是 `layered_etl.py` 落的 Parquet 文件（没注册到 metastore），需要建外部表映射：

```sql
CREATE EXTERNAL TABLE psi_supplier_ext (
  id BIGINT, supplier_code STRING, supplier_name STRING
) STORED AS PARQUET
LOCATION 'file:///D:/risk-graph-lab/data/warehouse/psi_supplier/';
```
