-- SparkSQL 示例：在 spark-sql CLI 中运行
-- 运行: spark-sql --master 'local[*]' -f sparksql_demo.sql
-- 说明: 用 VALUES 构造数据，无需先建表；演示 SparkSQL 的 CTE、窗口函数、条件聚合

-- 1. 基础查询：VALUES 构造临时数据
SELECT * FROM VALUES
  (1, '张三', '北京', 0, 5000.0),
  (2, '李四', '上海', 1, 98000.0),
  (3, '王五', '深圳', 2, 12000.0),
  (4, '赵六', '北京', 0, 3000.0)
AS t(id, name, city, risk, amount);

-- 2. 条件聚合（透视）：按城市统计各风险等级人数
WITH accounts AS (
  SELECT * FROM VALUES
    (1, '张三', '北京', 0),
    (2, '李四', '上海', 1),
    (3, '王五', '深圳', 2),
    (4, '赵六', '北京', 0),
    (5, '孙七', '上海', 2)
  AS t(id, name, city, risk)
)
SELECT city,
       COUNT(*) AS total,
       SUM(CASE WHEN risk = 0 THEN 1 ELSE 0 END) AS normal_cnt,
       SUM(CASE WHEN risk >= 1 THEN 1 ELSE 0 END) AS risky_cnt
FROM accounts
GROUP BY city
ORDER BY total DESC;

-- 3. 窗口函数：按城市 divisual 排名（SparkSQL 强项）
WITH tx AS (
  SELECT * FROM VALUES
    ('北京', '张三', 5000.0), ('北京', '李四', 8000.0),
    ('上海', '王五', 12000.0), ('上海', '赵六', 3000.0)
  AS t(city, name, amount)
)
SELECT city, name, amount,
       RANK() OVER (PARTITION BY city ORDER BY amount DESC) AS rank_in_city
FROM tx;

-- 4. 字符串与日期函数（对比 HiveSQL）
SELECT current_timestamp() AS now_ts,
       date_format(current_date(), 'yyyy-MM-dd') AS today,
       concat('风险', '等级', '2') AS concat_demo;
