@echo off
chcp 65001 >nul
title SupplyChain Graph Loader
echo ============================================
echo   供应链交易图谱加载（PSI 真实表 -^> Neo4j）
echo   前置：MySQL8 + 嵌入式 Neo4j 均需先启动
echo ============================================
echo.
set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202
set LIB=D:\risk-graph-lab\lib
set OUT=D:\rgbuild2
set CP=%OUT%;%LIB%\neo4j-java-driver-4.4.12.jar;%LIB%\mysql-connector-j-8.2.0.jar;%LIB%\reactive-streams-1.0.4.jar

cd /d D:\risk-graph-lab
if not exist %OUT% mkdir %OUT%
"%JAVA_HOME%\bin\javac.exe" -encoding UTF-8 -cp "%LIB%\neo4j-java-driver-4.4.12.jar;%LIB%\mysql-connector-j-8.2.0.jar" -d %OUT% src\main\java\com\riskgraph\config\Config.java src\main\java\com\riskgraph\graph\SupplyChainGraphLoader.java
if errorlevel 1 goto :err
copy /Y src\main\resources\application.properties %OUT%\ >nul
echo.
"%JAVA_HOME%\bin\java.exe" -Dfile.encoding=UTF-8 -cp "%CP%" com.riskgraph.graph.SupplyChainGraphLoader
goto :end
:err
echo 编译失败，请检查 JDK 与依赖 jar。
:end
echo.
pause
