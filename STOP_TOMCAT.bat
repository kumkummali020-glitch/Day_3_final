
@echo off
setlocal

set "BASE_DIR=%~dp0"
if "%BASE_DIR:~-1%"=="\" set "BASE_DIR=%BASE_DIR:~0,-1%"

set "JAVA_HOME=%BASE_DIR%\jre"
set "JRE_HOME=%BASE_DIR%\jre"
set "CATALINA_HOME=%BASE_DIR%\tomcat"
set "CATALINA_BASE=%BASE_DIR%\tomcat"

echo ==================================================
echo       Stopping Portable Apache Tomcat
echo ==================================================
echo.

if not exist "%CATALINA_HOME%\bin\shutdown.bat" (
    echo [ERROR] Tomcat shutdown script not found.
    pause
    exit /b 1
)

REM Check that this specific portable Tomcat is running
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p = Get-CimInstance Win32_Process | Where-Object { $_.Name -eq 'java.exe' -and $_.CommandLine -like ('*' + $env:CATALINA_BASE + '*') -and $_.CommandLine -like '*org.apache.catalina.startup.Bootstrap*' }; if ($p) { exit 0 } else { exit 1 }"

if errorlevel 1 (
    echo [INFO] Your portable Tomcat is not running.
    echo No shutdown command was sent.
    pause
    exit /b 0
)

echo [INFO] Your portable Tomcat was found.
echo Sending shutdown signal...

call "%CATALINA_HOME%\bin\shutdown.bat"

echo.
echo [DONE] Shutdown command sent to your portable Tomcat.
echo.
pause
