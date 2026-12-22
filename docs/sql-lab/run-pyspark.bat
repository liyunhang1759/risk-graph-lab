@echo off
chcp 65001 >nul
echo ============================================
echo  PySpark 示例一键运行（Python 3.10 + Spark 3.3.2）
echo ============================================
echo.

set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202
set PYTHONPATH=D:\spark\spark-3.3.2-bin-hadoop3\python;D:\spark\spark-3.3.2-bin-hadoop3\python\lib\py4j-0.10.9.5-src.zip
set PYSPARK_PYTHON=D:\risk-graph-lab\.venv310\Scripts\python.exe
rem Windows 写本地 Parquet 需要 winutils.exe / hadoop.dll
set HADOOP_HOME=D:\hadoop
set PATH=D:\hadoop\bin;%PATH%

cd /d D:\risk-graph-lab
if "%~1"=="" (
  .venv310\Scripts\python.exe docs\sql-lab\pyspark_demo.py
) else (
  .venv310\Scripts\python.exe %~1
)

echo.
pause
