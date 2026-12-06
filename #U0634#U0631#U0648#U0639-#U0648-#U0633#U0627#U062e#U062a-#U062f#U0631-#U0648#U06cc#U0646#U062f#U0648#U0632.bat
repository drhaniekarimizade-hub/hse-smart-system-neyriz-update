@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ================================================
echo   سامانه هوشمند HSE - سیمان سفید نی‌ریز
echo ================================================
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js نصب نیست. ابتدا نسخه LTS را از https://nodejs.org نصب کنید.
  pause
  exit /b 1
)
if not exist node_modules (
  echo در حال نصب پیش‌نیازها؛ برای این مرحله اینترنت لازم است...
  call npm install
  if errorlevel 1 goto failed
)
echo.
echo در حال اجرای سامانه...
call npm start
if errorlevel 1 goto failed
exit /b 0
:failed
echo.
echo عملیات با خطا متوقف شد. متن خطا را بررسی کنید.
pause
exit /b 1
