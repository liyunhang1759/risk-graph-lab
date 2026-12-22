@echo off
chcp 65001 >nul
echo ============================================
echo  启动 Spark ThriftServer（供 DBeaver 连接）
echo  端口: 10001（10000 被 Oracle emagent 占用）
echo ============================================
echo.

set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202
set HADOOP_HOME=D:\hadoop
set PATH=D:\hadoop\bin;%PATH%

cd /d D:\spark\spark-3.3.2-bin-hadoop3

echo 正在启动，请保持此窗口打开（关闭窗口即停止服务）...
echo 启动后可在 DBeaver 用 Apache Hive 连接 127.0.0.1:10001
echo.

rem 说明：java.library.path、warehouse 路径等含空格的配置已写入
rem D:\spark\spark-3.3.2-bin-hadoop3\conf\spark-defaults.conf，避免命令行引号问题
bin\spark-submit.cmd --class org.apache.spark.sql.hive.thriftserver.HiveThriftServer2 ^
  --master local[2] ^
  --conf spark.driver.memory=1g ^
  --conf spark.sql.shuffle.partitions=2 ^
  --conf spark.hadoop.hive.server2.thrift.port=10001 ^
  --conf spark.hadoop.hive.server2.thrift.bind.host=127.0.0.1

pause
