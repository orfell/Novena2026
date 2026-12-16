@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>&1
if not errorlevel 1 (
 start "" "http://localhost:8000/"
 py -3 -m http.server 8000 --bind 127.0.0.1
) else (
 where python >nul 2>&1
 if errorlevel 1 (
 echo Instala Python 3 o usa un servidor HTTP local.
 pause
 exit /b 1
 )
 start "" "http://localhost:8000/"
 python -m http.server 8000 --bind 127.0.0.1
)
endlocal
