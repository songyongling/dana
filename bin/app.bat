@echo off
setlocal enabledelayedexpansion

set APP_NAME=danaLive-0.0.1-SNAPSHOT
set BASE_DIR=%~dp0..
set JAR_PATH=%BASE_DIR%\lib\%APP_NAME%.jar
set CONF_PATH=%BASE_DIR%\conf\application.yml
set LOG_DIR=%BASE_DIR%\log
set PID_FILE=%BASE_DIR%\app.pid

if "%1"=="start" goto :start
if "%1"=="stop" goto :stop
if "%1"=="status" goto :status
if "%1"=="build" goto :build
goto :usage

:build
echo [%date% %time%] Building %APP_NAME%...
if exist "%BASE_DIR%\mvnw.cmd" (
    pushd %BASE_DIR%
    call mvnw.cmd clean package
    if not exist "target\%APP_NAME%.jar" (
        echo [%date% %time%] Build failed. JAR file not found.
        popd
        exit /b 1
    )
    if not exist "lib" mkdir lib
    copy /Y "target\%APP_NAME%.jar" "lib\"
    echo [%date% %time%] JAR file copied to lib directory.
    popd
) else (
    echo [%date% %time%] mvnw.cmd not found. Cannot build.
    exit /b 1
)
goto :eof

:start
REM Check if the application is already running
if exist %PID_FILE% (
    for /f "delims=" %%i in (%PID_FILE%) do set PID=%%i
    for /f "tokens=1" %%p in ('tasklist /fi "PID eq !PID!" /nh 2^>nul') do (
        if "%%p" neq "INFO:" (
            echo [%date% %time%] %APP_NAME% is already running.
            exit /b 1
        )
    )
    REM If we reach here, the PID file exists but the process doesn't
    echo [%date% %time%] Removing stale PID file.
    del %PID_FILE% 2>nul
)

REM Create log directory if it doesn't exist
if not exist %LOG_DIR% mkdir %LOG_DIR%

REM Check if JAR file exists
if not exist %JAR_PATH% (
    echo [%date% %time%] Error: JAR file not found at %JAR_PATH%
    echo [%date% %time%] Run '%~nx0 build' to build the application.
    exit /b 1
)

REM Check if config file exists
if not exist %CONF_PATH% (
    echo [%date% %time%] Error: Config file not found at %CONF_PATH%
    exit /b 1
)

echo [%date% %time%] Starting %APP_NAME%...
echo [%date% %time%] Starting %APP_NAME%... > %LOG_DIR%\app_start.log

REM Start the Java application with redirected output
start /b cmd /c "javaw -Dlogging.config=%BASE_DIR%\conf\logback-spring.xml -jar %JAR_PATH% --spring.config.location=%CONF_PATH% > %LOG_DIR%\app_output.log 2>&1"

REM Wait a moment for the process to start
timeout /t 2 > nul

REM Find the Java process and write its PID to the PID file
for /f "tokens=2" %%p in ('wmic process where "name='javaw.exe' and CommandLine like '%%%APP_NAME%%%'" get ProcessId /format:list 2^>nul ^| find "ProcessId"') do (
    set PID=%%p
    echo !PID! > %PID_FILE%
    echo [%date% %time%] %APP_NAME% started. PID: !PID!
    exit /b 0
)

echo [%date% %time%] Failed to start %APP_NAME%. Check logs for details.
exit /b 1

:stop
if exist %PID_FILE% (
    for /f "delims=" %%i in (%PID_FILE%) do set PID=%%i
    echo [%date% %time%] Stopping %APP_NAME%...
    taskkill /F /PID !PID! > nul 2>&1
    if not errorlevel 1 (
        del %PID_FILE% 2>nul
        echo [%date% %time%] %APP_NAME% stopped.
    ) else (
        echo [%date% %time%] Failed to stop process. Removing PID file anyway.
        del %PID_FILE% 2>nul
    )
) else (
    echo [%date% %time%] %APP_NAME% is not running.
)
goto :eof

:status
if exist %PID_FILE% (
    for /f "delims=" %%i in (%PID_FILE%) do set PID=%%i
    for /f "tokens=1" %%p in ('tasklist /fi "PID eq !PID!" /nh 2^>nul') do (
        if "%%p" neq "INFO:" (
            echo [%date% %time%] %APP_NAME% is running. PID: !PID!
            goto :eof
        )
    )
    echo [%date% %time%] %APP_NAME% is not running (stale PID file found).
    del %PID_FILE% 2>nul
) else (
    echo [%date% %time%] %APP_NAME% is not running.
)
goto :eof

:usage
echo Usage: %~nx0 {start^|stop^|status^|build} 