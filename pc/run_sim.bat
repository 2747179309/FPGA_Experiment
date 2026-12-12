@echo off
REM ============================================
REM  一键编译 + 仿真  (双击运行)
REM  用法：放在工程根目录，和 .xpr 同级
REM ============================================
set VBIN=D:\Xilinx\Vivado\2024.2\bin
cd /d "%~dp0"

if not exist sim_cli mkdir sim_cli
pushd sim_cli

echo.
echo ===== 第 1 步：编译 (xvlog) =====
%VBIN%\xvlog.bat --nolog ..\pc.srcs\sources_1\new\pc.v ..\pc.srcs\sim_1\new\tb_pc.v
if errorlevel 1 (
    echo.
    echo [X] 编译失败 —— 看上面第一个 ERROR 的行号
    popd & pause & exit /b 1
)

echo.
echo ===== 第 2 步：精化 (xelab) =====
%VBIN%\xelab.bat --nolog -debug typical tb_pc -s sim
if errorlevel 1 (
    echo.
    echo [X] 精化失败 —— 通常是端口名拼错或模块找不到
    popd & pause & exit /b 1
)

echo.
echo ===== 第 3 步：运行仿真 (xsim) =====
%VBIN%\xsim.bat --nolog sim -R

echo.
echo ===== 结束 =====
popd
pause
