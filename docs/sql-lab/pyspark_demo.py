# -*- coding: utf-8 -*-
"""
PySpark 示例：DataFrame API + SparkSQL 混写
运行: python pyspark_demo.py
环境: Python 3.13 + pandas/pyarrow + Spark 3.3.2 (local[*])
"""
from pyspark.sql import SparkSession

spark = (SparkSession.builder
         .appName("SQLDialectLab")
         .master("local[*]")                       # 用满本机 16 线程
         .config("spark.driver.memory", "2g")      # 24G 内存下很宽裕
         .config("spark.sql.shuffle.partitions", "4")  # 本地模式减少分区，避免太多小任务
         .getOrCreate())
spark.sparkContext.setLogLevel("WARN")

# 1. 用 Python 列表构造 DataFrame（PySpark 特色：Python 数据直接进 Spark）
data = [
    (1, "张三", "北京", 0, 5000.0),
    (2, "李四", "上海", 1, 98000.0),
    (3, "王五", "深圳", 2, 12000.0),
    (4, "赵六", "北京", 0, 3000.0),
    (5, "孙七", "上海", 2, 8000.0),
]
columns = ["id", "name", "city", "risk", "amount"]
df = spark.createDataFrame(data, columns)

print("=== 1. DataFrame 内容 ===")
df.show()

# 2. DataFrame API 风格（类 SQL 的链式调用）
print("=== 2. DataFrame API：按城市统计 ===")
from pyspark.sql import functions as F
df.groupBy("city").agg(
    F.count("*").alias("cnt"),
    F.sum(F.when(F.col("risk") >= 1, 1).otherwise(0)).alias("risky"),
    F.round(F.avg("amount"), 2).alias("avg_amt")
).orderBy(F.desc("cnt")).show()

# 3. SparkSQL 风格：注册临时视图后写 SQL
print("=== 3. SparkSQL：窗口函数排名 ===")
df.createOrReplaceTempView("accounts")
spark.sql("""
    SELECT city, name, amount,
           RANK() OVER (PARTITION BY city ORDER BY amount DESC) AS rank_in_city
    FROM accounts
""").show()

# 4. 与 pandas 互操作（PySpark 3.x 特色）
print("=== 4. 转 pandas DataFrame ===")
pdf = df.filter(F.col("risk") == 2).toPandas()
print(pdf)

print("=== 全部完成 ===")
spark.stop()
