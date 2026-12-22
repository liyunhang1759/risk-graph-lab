@echo off
chcp 65001 >nul
title Neo4jLoader Demo
echo ============================================
echo   编译并运行 Neo4jLoader（写入 + 风控查询）
echo   前置：先双击 start-neo4j.bat 启动服务
echo ============================================
echo.
set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202
set CP=C:\Users\lyunh\AppData\Local\Temp\rgbuild;D:\risk-graph-lab\lib\neo4j-java-driver-4.4.12.jar;D:\risk-graph-lab\lib\reactive-streams-1.0.4.jar

cd /d D:\risk-graph-lab
if not exist out mkdir out
"%JAVA_HOME%\bin\javac.exe" -encoding UTF-8 -cp "lib\neo4j-java-driver-4.4.12.jar" -d out src\main\java\com\riskgraph\config\Config.java src\main\java\com\riskgraph\graph\Neo4jLoader.java src\main\java\com\riskgraph\graph\VerifyNeo4j.java
if errorlevel 1 goto :err
copy /Y src\main\resources\application.properties out\ >nul
echo.
echo === 运行 Neo4jLoader ===
"%JAVA_HOME%\bin\java.exe" -Dfile.encoding=UTF-8 -cp "out;D:\risk-graph-lab\lib\neo4j-java-driver-4.4.12.jar;D:\risk-graph-lab\lib\reactive-streams-1.0.4.jar" com.riskgraph.graph.Neo4jLoader
echo.
echo === 验证落库数据 ===
"%JAVA_HOME%\bin\java.exe" -Dfile.encoding=UTF-8 -cp "out;D:\risk-graph-lab\lib\neo4j-java-driver-4.4.12.jar;D:\risk-graph-lab\lib\reactive-streams-1.0.4.jar" com.riskgraph.graph.VerifyNeo4j
goto :end
:err
echo 编译失败，请检查 JDK 与依赖 jar。
:end
echo.
pause
