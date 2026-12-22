@echo off
chcp 65001 >nul
title Hive 连接自检
echo ============================================
echo  Hive 连接自检（DBeaver 连 10001 排查）
echo ============================================
echo.

echo [1/4] 检查 ThriftServer 端口 10001...
netstat -ano | findstr ":10001" | findstr "LISTENING"
if errorlevel 1 (
  echo   [X] 10001 没监听！请先双击 start-thriftserver.bat 并保持窗口打开
) else (
  echo   [OK] 10001 正在监听
)

echo.
echo [2/4] 检查驱动 jar...
if exist "D:\risk-graph-lab\lib\hive-jdbc-2.3.9-standalone.jar" (
  echo   [OK] standalone 驱动存在
) else (
  echo   [X] 驱动缺失
)

echo.
echo [3/4] DBeaver 报过的错误（最近 Hive 相关）...
findstr /i "hive 10001 HiveDriver" "%APPDATA%\DBeaverData\workspace6\.metadata\.log" 2>nul | findstr /i "Invalid\|Class not found\|MESSAGE" >nul
if errorlevel 1 (
  echo   （无历史错误）
) else (
  echo   提示：若看到 "Invalid JDBC URL .../127.0.0.1"，数据库栏要填 default
  echo   提示：若看到 "Class not found HiveDriver"，要用 standalone jar 新建驱动
)

echo.
echo [4/4] 正确连接参数速查：
echo   主机=127.0.0.1  端口=10001  数据库=default  用户名/密码=留空
echo   驱动类=org.apache.hive.jdbc.HiveDriver
echo   jar=D:\risk-graph-lab\lib\hive-jdbc-2.3.9-standalone.jar
echo.
echo 详细步骤见：docs\sql-lab\DBeaver连接Hive修复指南.md
echo.
pause
