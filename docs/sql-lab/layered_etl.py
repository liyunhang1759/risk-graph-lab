# -*- coding: utf-8 -*-
"""
=============================================================================
风控交易图谱 · 分层转换示例（ODS -> DWD -> DWS）
=============================================================================
这个脚本演示你问的核心问题：

  1. HiveSQL / SparkSQL 不是"在 DBeaver 里点一下"执行的，
     而是作为【SQL 字符串】写在 Python/Java 程序里，通过 spark.sql(...) 调用。
  2. 数据的读写位置用【路径】指示。本地没有 HDFS 时，直接用本地磁盘路径
     （file:///D:/...），存成 Parquet 格式即可，完全不需要 Hadoop 集群。
  3. 每一层（ODS/DWD/DWS）就是一段 SQL + 一个输出路径，串起来就是"层间转换"。

运行方式（在本项目根目录 D:\risk-graph-lab 下）：
  set PYSPARK_PYTHON=D:\risk-graph-lab\.venv310\Scripts\python.exe
  set PYTHONPATH=D:\spark\spark-3.3.2-bin-hadoop3\python;D:\spark\spark-3.3.2-bin-hadoop3\python\lib\py4j-0.10.9.5-src.zip
  set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202
  .venv310\Scripts\python.exe docs\sql-lab\layered_etl.py

  （也可直接双击 run-pyspark.bat 后，把脚本路径换成本文件）
=============================================================================
"""

import os
from pyspark.sql import SparkSession

# Windows 上 Spark 写本地文件需要 winutils.exe（Linux 不需要这一步）
os.environ.setdefault("HADOOP_HOME", "D:\\hadoop")
os.environ.setdefault("hadoop.home.dir", "D:\\hadoop")

# ----------------------------------------------------------------------------
# 0. 数据根目录：所有层的表都落在这里，用本地路径，不需要 HDFS
# ----------------------------------------------------------------------------
BASE = "file:///D:/risk-graph-lab/data/warehouse"
ODS_DIR = BASE + "/ods"
DWD_DIR = BASE + "/dwd"
DWS_DIR = BASE + "/dws"

spark = (SparkSession.builder
         .appName("RiskGraphLayeredETL")
         .master("local[2]")
         .config("spark.driver.memory", "1g")
         .config("spark.sql.shuffle.partitions", "2")
         .getOrCreate())
spark.sparkContext.setLogLevel("ERROR")
print("Spark 版本:", spark.version)


# ============================================================================
# 第一层 ODS：原始数据层（贴源）
# 真实项目里 ODS 一般从 MySQL/Oracle 抽过来，这里先造一份模拟数据演示。
# 想接你自己的 MySQL，用下面注释里的 JDBC 写法替换即可。
# ============================================================================
print("\n===== [ODS] 写入原始交易流水 =====")

ods_sql = """
    SELECT * FROM VALUES
        (1001, 'A001', 'A002',  5000.00, '2026-12-20', 'transfer'),
        (1002, 'A002', 'A003', 98000.00, '2026-12-20', 'transfer'),
        (1003, 'A003', 'A004', 12000.00, '2026-12-20', 'cash'),
        (1004, 'A001', 'A003',  3000.00, '2026-12-20', 'transfer'),
        (1005, 'A004', 'A002', 150000.00, '2026-12-19', 'transfer')
    AS t(tx_id, src_id, dst_id, amount, dt, tx_type)
"""
# 关键：spark.sql(sql字符串) 返回一个 DataFrame，这就是 SparkSQL 的用法
ods_df = spark.sql(ods_sql)
ods_df.write.mode("overwrite").parquet(ODS_DIR + "/ods_transaction")
print("ODS 已落盘:", ODS_DIR + "/ods_transaction")

# 若要从你的 MySQL 读取（需把 mysql-connector jar 加进 --jars），写法如下：
# ods_df = (spark.read.format("jdbc")
#           .option("url", "jdbc:mysql://localhost:3306/risk_graph?useSSL=false&serverTimezone=Asia/Shanghai")
#           .option("dbtable", "transaction_log")
#           .option("user", "root").option("password", "123456").load())
# ods_df.write.mode("overwrite").parquet(ODS_DIR + "/ods_transaction")

# 把落盘的数据注册成临时视图，下一层就能用 SQL 查询它
spark.read.parquet(ODS_DIR + "/ods_transaction").createOrReplaceTempView("ods_transaction")


# ============================================================================
# 第二层 DWD：明细数据层（清洗、标准化、打标）
# 这一层就是你说的："spark_sql = ''' select ... where dt='20261220' '''"
# 只不过在 Python 里直接写成三引号字符串，传给 spark.sql()。
# ============================================================================
print("\n===== [DWD] 清洗 + 风险打标 =====")

dwd_sql = """
    SELECT
        tx_id,
        src_id,
        dst_id,
        CAST(amount AS DECIMAL(18,2)) AS amount,
        dt,
        tx_type,
        CASE WHEN amount >= 50000 THEN 1 ELSE 0 END AS is_large_amount,
        '20261220' AS etl_date
    FROM ods_transaction
    WHERE dt = '2026-12-20'
"""
dwd_df = spark.sql(dwd_sql)          # <-- SQL 字符串在这里被提交给 Spark 执行
dwd_df.write.mode("overwrite").parquet(DWD_DIR + "/dwd_transaction")
print("DWD 已落盘:", DWD_DIR + "/dwd_transaction")

spark.read.parquet(DWD_DIR + "/dwd_transaction").createOrReplaceTempView("dwd_transaction")


# ============================================================================
# 第三层 DWS：汇总数据层（按账户聚合，供图谱/报表使用）
# ============================================================================
print("\n===== [DWS] 按账户聚合统计 =====")

dws_sql = """
    SELECT
        src_id AS account_id,
        COUNT(*)              AS txn_cnt,
        SUM(amount)           AS total_amount,
        MAX(amount)           AS max_amount,
        SUM(is_large_amount)  AS large_txn_cnt
    FROM dwd_transaction
    GROUP BY src_id
"""
dws_df = spark.sql(dws_sql)
dws_df.write.mode("overwrite").parquet(DWS_DIR + "/dws_account_summary")
print("DWS 已落盘:", DWS_DIR + "/dws_account_summary")


# ============================================================================
# 查看结果：从本地路径读回来（模拟"下游应用读取分层结果"）
# ============================================================================
print("\n===== DWS 层结果（从本地 Parquet 读回）=====")
result = spark.read.parquet(DWS_DIR + "/dws_account_summary")
result.orderBy(result.total_amount.desc()).show(truncate=False)

print("===== 每层落盘的文件 =====")
for d in (ODS_DIR, DWD_DIR, DWS_DIR):
    print(" ", d.replace("file:///", ""))

spark.stop()
print("\n分层转换全部完成（全程无 HDFS、无 Hadoop 集群）")
