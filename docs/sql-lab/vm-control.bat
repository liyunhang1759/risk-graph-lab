@echo off
chcp 65001 >nul
title 虚拟机控制 - CentOS(node100)
echo ============================================
echo  虚拟机控制（Hadoop + Azkaban 那台 CentOS）
echo  配置文件: D:\vm-linux\linux\node100.vmx
echo ============================================
echo.
echo   1. 启动虚拟机（后台无窗口）
echo   2. 查看运行状态
echo   3. 挂起虚拟机（保存当前状态）
echo   4. 强制关机（hard，未保存内容会丢失）
echo   5. 获取虚拟机 IP（需 VMware Tools）
echo   6. 退出
echo.
set /p choice=请选择 [1-6]:

set VMX=D:\vm-linux\linux\node100.vmx
set VMRUN=D:\VMware\vmrun.exe

if "%choice%"=="1" (
  echo 正在启动...
  "%VMRUN%" start "%VMX%" nogui
  echo 已发出启动命令，请等 20-30 秒后用菜单 2 查看状态
)
if "%choice%"=="2" (
  "%VMRUN%" list
)
if "%choice%"=="3" (
  "%VMRUN%" suspend "%VMX%"
  echo 已挂起
)
if "%choice%"=="4" (
  set /p pwd=请输入虚拟机 root 密码:
  "%VMRUN%" stop "%VMX%" root %pwd% hard
  echo 已关机
)
if "%choice%"=="5" (
  "%VMRUN%" getGuestIPAddress "%VMX%"
  echo 若报 VMware Tools 未运行，请在 VMware 界面里用 ifconfig 查 IP
)
if "%choice%"=="6" exit

echo.
pause
