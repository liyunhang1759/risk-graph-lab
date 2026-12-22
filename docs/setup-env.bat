@echo off
chcp 65001 >nul
echo ============================================
echo  配置 Java 8 开发环境（JDK 已安装）
echo ============================================
echo.

set JDK_HOME=C:\Program Files\Java\jdk1.8.0_202

if not exist "%JDK_HOME%\bin\javac.exe" (
    echo [错误] 未找到 JDK: %JDK_HOME%
    echo 请修改本脚本中的 JDK_HOME 为实际 JDK 路径。
    pause
    exit /b 1
)

echo 设置用户级环境变量 JAVA_HOME = %JDK_HOME%
setx JAVA_HOME "%JDK_HOME%" >nul

echo 更新 PATH，加入 %%JAVA_HOME%%\bin
setx PATH "%PATH%;%JDK_HOME%\bin" >nul

echo.
echo [完成] 环境变量已写入（用户级）。
echo 请重新打开 VSCode / 终端 使其生效。
echo.
echo 验证方法：打开新的命令行窗口，执行：
echo   java -version
echo   javac -version
echo.
pause
