# 六种 SQL 方言关键语法对比

用同一个需求（按城市统计各风险等级的账户数，取前 3）对比不同引擎的写法差异。

## 1. 分页（取前 3 名）

| 引擎 | 写法 |
|---|---|
| SQLite / MySQL | `LIMIT 3` |
| PostgreSQL | `LIMIT 3` |
| Oracle 11g | `WHERE ROWNUM <= 3`（嵌套子查询排序） |
| Oracle 12c+ | `FETCH FIRST 3 ROWS ONLY` |
| HiveSQL | `LIMIT 3` |
| SparkSQL | `LIMIT 3` |

## 2. 字符串拼接

| 引擎 | 写法 |
|---|---|
| SQLite | `a \|\| b` |
| MySQL | `CONCAT(a, b)` |
| Oracle | `a \|\| b` |
| HiveSQL / SparkSQL | `CONCAT(a, b)` |

## 3. 当前时间

| 引擎 | 写法 |
|---|---|
| SQLite | `datetime('now','localtime')` |
| MySQL | `NOW()` |
| Oracle | `SYSDATE` |
| HiveSQL / SparkSQL | `current_timestamp()` |

## 4. 条件聚合（按风险等级透视）

```sql
-- MySQL / SQLite / SparkSQL / HiveSQL 通用
SELECT city,
  SUM(CASE WHEN risk=0 THEN 1 ELSE 0 END) AS normal,
  SUM(CASE WHEN risk>=1 THEN 1 ELSE 0 END) AS risky
FROM account GROUP BY city;
```

```sql
-- Oracle 11g 同样支持 CASE，但空值处理用 NVL 而非 IFNULL
SELECT city, SUM(CASE WHEN risk=0 THEN 1 ELSE 0 END) AS normal
FROM account GROUP BY city;
```

## 5. 建表语法差异

| 需求 | SQLite | MySQL | Oracle | HiveSQL |
|---|---|---|---|---|
| 自增主键 | `INTEGER PRIMARY KEY` | `BIGINT AUTO_INCREMENT` | `NUMBER GENERATED AS IDENTITY`（12c+） | 无自增，用 `distribute by` |
| 存储格式 | 单文件 db | InnoDB | 表空间 | ORC/Parquet（列式） |
| 分区 | 不支持 | `PARTITION BY` | `PARTITION BY` | `PARTITIONED BY (dt string)` |

## 6. HiveSQL 特有概念

- **外部表 vs 内部表**：`CREATE EXTERNAL TABLE` 删表不删数据。
- **分区表**：`PARTITIONED BY (dt STRING)`，查询时 `WHERE dt='2026-12-20'` 可裁剪分区。
- **分桶**：`CLUSTERED BY (id) INTO 4 BUCKETS`，优化 JOIN。
- **Load 数据**：`LOAD DATA LOCAL INPATH '...' INTO TABLE ...`，不是 INSERT。
- **SQL 方言**：HiveQL 不支持 UPDATE/DELETE（老版本），以追加为主。

## 7. SparkSQL 特有优势

- 同一个引擎可读多种数据源：JDBC、Parquet、JSON、CSV、Hive 表。
- DataFrame API 与 SQL 混写：`df.createOrReplaceTempView("t")` 后直接 `spark.sql("SELECT ...")`。
- 统一批处理与流处理（Structured Streaming）。
