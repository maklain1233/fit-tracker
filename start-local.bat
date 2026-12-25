@echo off
chcp 65001 >nul
title Фитнес Трекер - локальный сервер
cd /d "%~dp0"

where node >nul 2>nul
if %errorlevel%==0 (
    echo Запуск локального сервера (Node.js)...
    echo.
    node server.js
    goto :eof
)

where python >nul 2>nul
if %errorlevel%==0 (
    echo Запуск локального сервера (Python)...
    echo.
    python -m http.server 8080
    goto :eof
)

echo Не найден Node.js или Python.
echo Установите Node.js: https://nodejs.org
pause
