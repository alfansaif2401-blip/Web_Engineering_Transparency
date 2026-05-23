@echo off
chcp 65001 > nul
title DevPulse Hub

echo.
echo  ██████╗ ███████╗██╗   ██╗██████╗ ██╗   ██╗██╗     ███████╗███████╗
echo  ██╔══██╗██╔════╝██║   ██║██╔══██╗██║   ██║██║     ██╔════╝██╔════╝
echo  ██║  ██║█████╗  ██║   ██║██████╔╝██║   ██║██║     ███████╗█████╗
echo  ██║  ██║██╔══╝  ╚██╗ ██╔╝██╔═══╝ ██║   ██║██║     ╚════██║██╔══╝
echo  ██████╔╝███████╗ ╚████╔╝ ██║     ╚██████╔╝███████╗███████║███████╗
echo  ╚═════╝ ╚══════╝  ╚═══╝  ╚═╝      ╚═════╝ ╚══════╝╚══════╝╚══════╝
echo.
echo  Engineering Transparency Hub
echo.

:: Check Node.js
where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js not found! Install from https://nodejs.org
  pause
  exit /b 1
)

echo [OK] Node.js detected: 
node --version

:: Install dependencies
echo.
echo [1/3] Installing root dependencies...
call npm install --silent
if errorlevel 1 ( echo [ERROR] Root install failed && pause && exit /b 1 )

echo [2/3] Installing backend dependencies...
cd backend
call npm install --silent
if errorlevel 1 ( echo [ERROR] Backend install failed && pause && exit /b 1 )
cd ..

echo [3/3] Installing frontend dependencies...
cd frontend
call npm install --silent
if errorlevel 1 ( echo [ERROR] Frontend install failed && pause && exit /b 1 )
cd ..

echo.
echo ========================================
echo   DevPulse Hub is starting!
echo ========================================
echo.
echo   Frontend : http://localhost:5173
echo   Backend  : http://localhost:5000
echo.
echo   Demo Login:
echo   Superadmin: superadmin@devpulse.io / super123
echo   Admin:      admin@devpulse.io / admin123
echo.
echo   Press Ctrl+C to stop
echo.

call npm start

pause
