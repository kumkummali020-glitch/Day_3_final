
@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ==========================================
REM DAY 3 FINAL - PORTABLE PROJECT LAUNCHER
REM ==========================================

set "BASE_DIR=%~dp0"
if "%BASE_DIR:~-1%"=="\" set "BASE_DIR=%BASE_DIR:~0,-1%"

set "JAVA_HOME=%BASE_DIR%\jre"
set "JRE_HOME=%BASE_DIR%\jre"
set "CATALINA_HOME=%BASE_DIR%\tomcat"
set "CATALINA_BASE=%BASE_DIR%\tomcat"
set "PATH=%JRE_HOME%\bin;%PATH%"

echo ==========================================
echo       DAY 3 FINAL - ALL 10 PROJECTS
echo ==========================================
echo.

REM Check bundled Java
if not exist "%JRE_HOME%\bin\java.exe" (
    echo ERROR: Bundled Java not found.
    pause
    exit /b 1
)

REM Check bundled Tomcat
if not exist "%CATALINA_HOME%\bin\startup.bat" (
    echo ERROR: Bundled Tomcat not found.
    pause
    exit /b 1
)

REM Check all 10 WAR files in wars folder
set "WAR_DIR=%BASE_DIR%\wars"

if not exist "%WAR_DIR%" (
    echo ERROR: wars folder not found.
    pause
    exit /b 1
)

set "APPS=Problem_01_Student_Information Problem_02_Square_and_Cube Problem_03_JSP_Lifecycle Problem_04_Session_Implicit_Objects Problem_05_Login_EL Problem_06_JSTL_Conditions Problem_07_JSTL_ForEach Problem_08_Custom_Tags Project_09_Student_Registration Project_10_Student_Marks_MVC"

echo Checking and copying all 10 project WAR files...

for %%A in (%APPS%) do (
    if not exist "%WAR_DIR%\%%A.war" (
        echo ERROR: Missing "%WAR_DIR%\%%A.war"
        pause
        exit /b 1
    )

    if not exist "%CATALINA_HOME%\webapps\%%A.war" (
        copy /Y "%WAR_DIR%\%%A.war" "%CATALINA_HOME%\webapps\" >nul
        if errorlevel 1 (
            echo ERROR: Could not copy %%A.war
            pause
            exit /b 1
        )
    )
)

echo All 10 WAR files are present.
echo.

REM Avoid starting a second Tomcat instance
netstat -ano | findstr ":8080 " | findstr "LISTENING" >nul 2>&1
if not errorlevel 1 (
    echo ERROR: Port 8080 is already occupied.
    echo Check whether your portable Tomcat is already running.
    pause
    exit /b 1
)

REM Start bundled Tomcat
echo Starting bundled Tomcat using bundled Java...
call "%CATALINA_HOME%\bin\startup.bat"

if errorlevel 1 (
    echo ERROR: Tomcat could not start.
    pause
    exit /b 1
)

REM Wait for Tomcat
echo Waiting for Tomcat...
set /a COUNT=0

:WAIT_LOOP
timeout /t 2 /nobreak >nul

netstat -ano | findstr ":8080 " | findstr "LISTENING" >nul 2>&1
if not errorlevel 1 goto SERVER_READY

set /a COUNT+=1
if !COUNT! LSS 15 goto WAIT_LOOP

echo ERROR: Tomcat did not start on port 8080.
pause
exit /b 1

:SERVER_READY
echo.
echo Tomcat is running.
echo Opening all 10 projects...

start "" "http://localhost:8080/Problem_01_Student_Information/"
start "" "http://localhost:8080/Problem_02_Square_and_Cube/"
start "" "http://localhost:8080/Problem_03_JSP_Lifecycle/"
start "" "http://localhost:8080/Problem_04_Session_Implicit_Objects/"
start "" "http://localhost:8080/Problem_05_Login_EL/"
start "" "http://localhost:8080/Problem_06_JSTL_Conditions/"
start "" "http://localhost:8080/Problem_07_JSTL_ForEach/"
start "" "http://localhost:8080/Problem_08_Custom_Tags/"
start "" "http://localhost:8080/Project_09_Student_Registration/"
start "" "http://localhost:8080/Project_10_Student_Marks_MVC/"

echo.
echo ==========================================
echo All 10 project URLs have been opened.
echo ==========================================
echo Use STOP_TOMCAT.bat to stop the server.
pause
