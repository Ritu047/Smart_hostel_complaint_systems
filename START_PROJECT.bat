@echo off
title Smart Hostel Complaint System
color 0A
echo.
echo  ==========================================
echo   🏠 Smart Hostel Complaint System
echo  ==========================================
echo.
echo  Starting Backend Server (Port 5000)...
echo  Starting Frontend Server (Port 3000)...
echo.

:: Refresh PATH to include Node.js
set "PATH=%PATH%;C:\Program Files\nodejs"

:: Start backend in a new window
start "BACKEND - Smart Hostel" cmd /k "cd /d %~dp0Backend && node server.js"

:: Wait 2 seconds for backend to boot
timeout /t 2 /nobreak >nul

:: Start frontend in a new window
start "FRONTEND - Smart Hostel" cmd /k "npx http-server %~dp0Frontend -p 3000 -c-1 --cors"

:: Wait 2 seconds for frontend to boot
timeout /t 2 /nobreak >nul

:: Open browser
echo  Opening browser...
start http://localhost:3000

echo.
echo  ==========================================
echo   ✅ Project is running!
echo  ==========================================
echo   Frontend : http://localhost:3000
echo   Backend  : http://localhost:5000
echo  ------------------------------------------
echo   Student  : ID=S001 / Password=1234
echo   Admin    : warden / admin123
echo  ==========================================
echo.
echo  Close this window or press any key to exit.
pause >nul
