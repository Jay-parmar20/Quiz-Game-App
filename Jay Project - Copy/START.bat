@echo off
echo ==========================================
echo Quiz App Server Starter
echo ==========================================
echo.

cd /d "%~dp0"

echo Starting server on port 8000...
echo.

npx --yes http-server -p 8000 -a 0.0.0.0 --cors

pause

