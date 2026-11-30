@echo off
chcp 65001 >nul
title Crear instalador de Mi Dia
echo ==========================================
echo       MI DIA - COMPILADOR PARA WINDOWS
echo ==========================================
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: No se encuentra Node.js.
  echo Instala la version LTS desde https://nodejs.org/
  echo Despues cierra y vuelve a abrir esta ventana.
  pause
  exit /b 1
)
where npm >nul 2>nul
if errorlevel 1 (
  echo ERROR: No se encuentra npm. Reinstala Node.js LTS.
  pause
  exit /b 1
)
echo [1/3] Instalando dependencias...
call npm install
if errorlevel 1 (
  echo ERROR al instalar dependencias.
  pause
  exit /b 1
)
echo.
echo [2/3] Generando el instalador EXE...
call npm run dist
if errorlevel 1 (
  echo ERROR durante la compilacion.
  pause
  exit /b 1
)
echo.
echo [3/3] Proceso terminado.
echo Busca el instalador dentro de la carpeta dist.
echo.
pause
