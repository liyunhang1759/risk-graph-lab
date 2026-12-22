@echo off
chcp 65001 >nul
echo ============================================
echo  设置 MySQL root 密码 + 创建风控图谱数据库
echo ============================================
echo.

set MYSQL_HOME=D:\mysql8\mysql-8.0.28-winx64
set ROOT_PWD=123456

echo [步骤1/3] 修改 root 密码为 %ROOT_PWD% ...
"%MYSQL_HOME%\bin\mysql" -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '%ROOT_PWD%';"
if errorlevel 1 (
    echo [错误] 修改密码失败。请确认 MySQL 服务已启动且 root 当前无密码。
    pause
    exit /b 1
)
echo   密码已设置为 %ROOT_PWD%

echo.
echo [步骤2/3] 创建 risk_graph 数据库...
"%MYSQL_HOME%\bin\mysql" -u root -p%ROOT_PWD% -e "CREATE DATABASE IF NOT EXISTS risk_graph DEFAULT CHARACTER SET utf8mb4;"
echo   数据库已创建。

echo.
echo [步骤3/3] 导入风控图谱表与模拟数据...
"%MYSQL_HOME%\bin\mysql" -u root -p%ROOT_PWD% risk_graph < "D:\risk-graph-lab\sql\mysql_schema.sql"
if errorlevel 1 (
    echo [警告] 导入数据失败，可手动执行: mysql -u root -p%ROOT_PWD% risk_graph ^< sql\mysql_schema.sql
)

echo.
echo ============================================
echo  完成！验证连接：
echo   "%MYSQL_HOME%\bin\mysql" -u root -p%ROOT_PWD% -e "SELECT VERSION();"
echo ============================================
pause
