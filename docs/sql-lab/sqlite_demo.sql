-- SQLite 示例：风控场景小库，演示 SQLite 特有 SQL 语法
-- 运行: sqlite3.exe risk_demo.db < sqlite_demo.sql
CREATE TABLE IF NOT EXISTS account(id INTEGER PRIMARY KEY, name TEXT, city TEXT, risk INTEGER);
CREATE TABLE IF NOT EXISTS txn(id INTEGER PRIMARY KEY, src INTEGER, dst INTEGER, amount REAL, tag TEXT);
INSERT OR REPLACE INTO account VALUES(1,'张三','北京',0),(2,'李四','上海',1),(3,'王五','深圳',2),(4,'赵六','北京',0);
INSERT OR REPLACE INTO txn VALUES(1,1,2,5000,'transfer'),(2,2,3,98000,'transfer'),(3,3,4,12000,'cash'),(4,1,3,3000,'transfer');

-- SQLite 特有：|| 字符串拼接、printf、GROUP_CONCAT、日期函数
SELECT printf('%s(%s) 风险%d', name, city, risk) AS info FROM account;
SELECT src, GROUP_CONCAT(dst) AS 对手方, SUM(amount) AS 总额 FROM txn GROUP BY src;
SELECT datetime('now','localtime') AS 当前时间, date('2026-12-20','+7 day') AS 七天后;

-- 对比练习：条件聚合（与 MySQL/SparkSQL 通用写法相同）
SELECT city,
  SUM(CASE WHEN risk=0 THEN 1 ELSE 0 END) AS normal,
  SUM(CASE WHEN risk>=1 THEN 1 ELSE 0 END) AS risky
FROM account GROUP BY city;
