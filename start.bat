@echo off
title ZBrush Hard Surface Guide - Servidor Local
cd /d "X:\Proyectos\ZbrushLearningWeb\HardSurfaces"

echo.
echo === ZBrush Hard Surface Guide ===
echo Servidor web local iniciando...
echo.
echo Presiona Ctrl+C para detener el servidor
echo.

:: Iniciar servidor Python en puerto 8000
python -m http.server 8000

:: Abrir navegador después de un corto delay
timeout /t 1 /nobreak >nul
start "http://localhost:8000" http://localhost:8000/index.html

:: Mantener la ventana abierta
cmd /k