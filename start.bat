@echo off
rem Console launcher: run in the background without a console window.
rem A second double-click while the console is running just opens the page.
setlocal
cd /d "%~dp0"
set "PYW=pythonw"
where py >nul 2>nul
if errorlevel 1 goto :run
for /f "delims=" %%i in ('py -3 -c "import sys; print(sys.executable)"') do set "PYEXE=%%i"
if defined PYEXE set "PYW=%PYEXE:python.exe=pythonw.exe%"
:run
start "" "%PYW%" server.py --launcher %*
