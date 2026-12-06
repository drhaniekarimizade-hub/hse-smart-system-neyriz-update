@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo ابتدا Node.js نسخه LTS را نصب کنید.
  pause
  exit /b 1
)
if not exist node_modules (
  echo در حال نصب پیش‌نیازها؛ اینترنت لازم است...
  call npm install
  if errorlevel 1 goto failed
)
echo در حال ساخت نصاب ویندوز 64 بیتی...
call npm run dist
if errorlevel 1 goto failed
echo.
echo نصاب در پوشه release ساخته شد.
pause
exit /b 0
:failed
echo ساخت نصاب ناموفق بود. متن خطا را بررسی کنید.
pause
exit /b 1
