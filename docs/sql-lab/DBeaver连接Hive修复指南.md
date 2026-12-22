# DBeaver 连不上本地 Hive —— 诊断与修复（2026-12-20 实测）

## 一、真正的两个原因（从 DBeaver 日志挖出来的）

我查了 `DBeaverData\workspace6\.metadata\.log`，看到的报错是：

```
Invalid JDBC URL: jdbc:hive2://localhost:10001/127.0.0.1
Class not found: org.apache.hive.jdbc.HiveDriver
Error creating driver 'Hadoop / Apache Hive 2' instance
```

**原因 1：URL 填错了（最主要）**

你把 `127.0.0.1` 既填进了「主机」栏，又填进了「数据库/路径」栏，DBeaver 拼出
`jdbc:hive2://localhost:10001/127.0.0.1` —— 最后那段 `/127.0.0.1` 被当成数据库名，非法。

✅ 正确：**「数据库」栏填 `default`**（或留空），不要填 IP。

**原因 2：驱动类型不对**

你用的 `HiveJDBC42.jar` 是 **AWS 的驱动**（类名 `com.amazon.hive.jdbc.HS2Driver`，给 AWS EMR 用的）。
但 DBeaver 的「Hadoop / Apache Hive 2」连接类型**硬编码找 `org.apache.hive.jdbc.HiveDriver`**，
AWS jar 里没这个类 → `ClassNotFoundException`。

另外 DBeaver 内置的 Hive 驱动指向一个 GitHub 远程 uber-jar，本机没下载成功（驱动目录是空的），同样导致 ClassNotFound。

> 补充：我实测 AWS 驱动本身其实也能连（用 `com.amazon.hive.jdbc.HS2Driver` 直接写 JDBC 程序），
> 但在 DBeaver 的 Hive 连接类型下用不了——所以问题在"DBeaver 怎么配"，不在"驱动能不能连"。

---

## 二、已为你下载好的驱动（在 lib 文件夹）

| 文件 | 大小 | 说明 |
|---|---|---|
| `D:\risk-graph-lab\lib\hive-jdbc-2.3.9-standalone.jar` | 58 MB | **推荐**，自带全部依赖，单独一个 jar 就能连 |
| `D:\risk-graph-lab\lib\hive-jdbc-2.3.9.jar` | 114 KB | Spark 内置的同版本 jar，依赖太多，DBeaver 用不了 |

standalone 版已实测：单独用它就能连上 `127.0.0.1:10001`（`SELECT 1` 返回正常）。版本 2.3.9 与 Spark 3.3.2 内置 Hive 完全一致。

---

## 三、DBeaver 配置步骤（照做必成）

### 第 1 步：确认 ThriftServer 开着

`start-thriftserver.bat` 的黑窗口必须保持打开。当前是开着的（10001 在监听）。

### 第 2 步：新建一个自定义驱动（不要直接用内置的 Hive 2）

1. DBeaver 菜单：**窗口 → 首选项 → 连接 → 驱动器**
2. 点 **新建**，填写：
   - **驱动器名称**：`Spark Hive Local`（随便起）
   - **类名**：`org.apache.hive.jdbc.HiveDriver`
   - **URL 模板**：`jdbc:hive2://{host}:{port}/{database}`
   - **默认端口**：`10001`
3. 切到 **库** 标签 → 点 **添加文件** → 选
   `D:\risk-graph-lab\lib\hive-jdbc-2.3.9-standalone.jar`
4. 确定保存。

### 第 3 步：新建连接

1. 主界面 **新建数据库连接** → 搜你刚建的 `Spark Hive Local`（或在"全部"里找）
2. 填写：
   - **主机**：`127.0.0.1`（或 `localhost`）
   - **端口**：`10001`
   - **数据库**：`default` ← **关键，不要填 IP！**
   - **用户名**：留空
   - **密码**：留空
3. 点 **测试连接** → 应显示"已连接"。

### 常见错误对照

| 报错 | 原因 | 解决 |
|---|---|---|
| `Invalid JDBC URL .../127.0.0.1` | 数据库栏填了 IP | 改成 `default` |
| `Class not found: org.apache.hive.jdbc.HiveDriver` | 用了 AWS 驱动 / jar 没加载 | 用 standalone jar 新建驱动 |
| `Connection refused` | ThriftServer 没开 | 双击 `start-thriftserver.bat` 并保持窗口 |
| 连上但查不到表 | 正常，ThriftServer 内存里没有持久表 | 用 `spark.sql` 建表或用分层脚本落盘后再查 |

---

## 四、一个重要提醒：DBeaver 里查不到你分层脚本的表

`layered_etl.py` 写的 Parquet 在 `D:\risk-graph-lab\data\warehouse\`，那是**本地文件**，
不会自动出现在 ThriftServer 的 Hive 元数据里。要在 DBeaver 里查到，需要先在 ThriftServer 里注册表：

```sql
-- 在 DBeaver 的 SQL 编辑器里执行（ThriftServer 里注册外部表指向本地 Parquet）
CREATE EXTERNAL TABLE dws_account_summary (
  account_id STRING,
  txn_cnt BIGINT,
  total_amount DECIMAL(18,2),
  max_amount DECIMAL(18,2),
  large_txn_cnt BIGINT
)
STORED AS PARQUET
LOCATION 'file:///D:/risk-graph-lab/data/warehouse/dws/dws_account_summary';

SELECT * FROM dws_account_summary;
```

这样 DBeaver 就能查到本地 Parquet 数据了。

---

## 五、验证记录（我实测过的）

```
驱动 standalone 2.3.9 + URL jdbc:hive2://127.0.0.1:10001/default + 空账号密码
→ RESULT: OK, test=1   ✓
```

ThriftServer 状态和日志检查命令（排查用）：

```bash
netstat -ano | grep 10001          # 看端口
grep -i hive DBeaverData/workspace6/.metadata/.log   # 看 DBeaver 报错
```
