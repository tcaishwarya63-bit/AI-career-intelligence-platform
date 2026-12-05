@echo off
title CareerCast AI Platform Launcher
echo ========================================================
echo   Starting CareerCast AI Intelligence Platform
echo ========================================================
echo.

cd /d "%~dp0"

echo [1/2] Launching FastAPI Backend on http://localhost:8000 ...
start "FastAPI Backend" cmd /k "python -m uvicorn server:app --app-dir ml --host 0.0.0.0 --port 8000 --reload"

timeout /t 2 /nobreak >nul

echo [2/2] Launching Vite Frontend on http://localhost:5173 ...
start "Vite Dev Server" cmd /k "npm run dev"

echo.
echo ========================================================
echo Both servers are starting up!
echo - Web App: http://localhost:5173
echo - API Docs: http://localhost:8000/docs
echo ========================================================
echo.
pause
