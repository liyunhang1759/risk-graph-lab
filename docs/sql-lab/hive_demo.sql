-- HiveSQL 示例：在 Spark 的 Hive 兼容模式（spark-sql --conf spark.sql.hive...）或直接 spark-sql 中运行
-- 说明: HiveQL 大部分语法与 SparkSQL 兼容，这里突出 Hive 特有概念（分区表、CTAS、LOAD）

-- 1. 建外部表（Hive 特有：删表不删数据）
CREATE EXTERNAL TABLE IF NOT EXISTS risk_account (
  id BIGINT,
  name STRING,
  city STRING,
  risk INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/tmp/risk_account';

-- 2. 分区表（Hive 核心优化：按 dt 分区，查询可裁剪）
CREATE TABLE IF NOT EXISTS risk_txn (
  tx_id BIGINT,
  src BIGINT,
  dst BIGINT,
  amount DOUBLE
)
PARTITIONED BY (dt STRING)
STORED AS PARQUET;

-- 3. CTAS（Create Table As Select）—— Hive/SparkSQL 常用建表方式
CREATE TABLE risk_summary AS
SELECT city, COUNT(*) AS cnt, AVG(risk) AS avg_risk
FROM risk_account
GROUP BY city;

-- 4. 条件聚合（Hive 与 SparkSQL 通用写法）
SELECT city,
       SUM(CASE WHEN risk = 0 THEN 1 ELSE 0 END) AS normal_cnt,
       SUM(CASE WHEN risk >= 1 THEN 1 ELSE 0 END) AS risky_cnt
FROM risk_account
GROUP BY city;

-- 5. HiveQL 特有函数：日期与字符串
SELECT from_unixtime(unix_timestamp(), 'yyyy-MM-dd HH:mm:ss') AS now_str,
       concat_ws('-', '2026', '12', '20') AS date_str;

-- 6. 分区查询（WHERE 分区字段命中时只扫描对应分区）
SELECT * FROM risk_txn WHERE dt = '2026-12-20';
