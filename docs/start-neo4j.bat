@echo off
chcp 65001 >nul
title Embedded Neo4j Server (Bolt 7687)
echo ============================================
echo   嵌入式 Neo4j 3.5.35 服务端
echo   Bolt 端口: 7687
echo   数据目录: D:\neo4j-embedded\data
echo ============================================
echo.
echo 保持本窗口开启 = 服务运行中；关闭窗口 = 服务停止。
echo.
set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202
cd /d D:\neo4j-embedded
"%JAVA_HOME%\bin\java.exe" -Dfile.encoding=UTF-8 -jar target\neo4j-embedded-server-1.0-SNAPSHOT.jar
pause
