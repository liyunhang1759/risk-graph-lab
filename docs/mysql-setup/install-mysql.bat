@echo off
chcp 65001 >nul
echo ============================================
echo  MySQL 8.0.28 免安装版 一键安装脚本
echo ============================================
echo.

set MYSQL_HOME=D:\mysql8\mysql-8.0.28-winx64
set MYINI=D:\risk-graph-lab\docs\mysql-setup\my.ini

echo [步骤1/4] 检查解压目录...
if not exist "%MYSQL_HOME%\bin\mysqld.exe" (
    echo [错误] 未找到 %MYSQL_HOME%\bin\mysqld.exe
    echo 请先把 mysql-8.0.28-winx64.zip 解压到 D:\mysql8\ 目录。
    pause
    exit /b 1
)
echo   目录正常: %MYSQL_HOME%

echo.
echo [步骤2/4] 复制配置文件 my.ini 到 MySQL 目录...
copy /Y "%MYINI%" "%MYSQL_HOME%\my.ini" >nul
echo   已复制。

echo.
echo [步骤3/4] 初始化数据目录（无密码模式，便于首次设置 root 密码）...
cd /d "%MYSQL_HOME%\bin"
mysqld --initialize-insecure --console
if errorlevel 1 (
    echo [错误] 初始化失败，请检查上方错误信息。
    pause
    exit /b 1
)
echo   初始化完成。

echo.
echo [步骤4/4] 安装 MySQL 服务并启动...
mysqld --install MySQL8 --defaults-file="%MYSQL_HOME%\my.ini"
net start MySQL8
if errorlevel 1 (
    echo [提示] 服务启动失败，可能是权限不足。
    echo 请右键本脚本 -> 以管理员身份运行，再试一次。
    pause
    exit /b 1
)
echo.
echo ============================================
echo  安装完成！MySQL 服务已启动，root 初始无密码。
echo  下一步：运行 set-root-password.bat 设置 root 密码。
echo ============================================
pause
