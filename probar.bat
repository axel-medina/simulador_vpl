@echo off
setlocal
set "RAIZ=%~dp0"
set "RAIZ=%RAIZ:~0,-1%"
set "CARPETA=%~1"
if not defined CARPETA set /p "CARPETA=Arrastra aca la carpeta del ejercicio y presiona Enter: "
if not defined CARPETA goto fin
set "CARPETA=%CARPETA:"=%"
cd /d "%CARPETA%" || goto fin

:probar
cls
where gcc >nul 2>nul || goto sin_gcc
if not exist build\Debug mkdir build\Debug
gcc -g *.c -o build\Debug\outDebug.exe || goto otra
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%RAIZ%\simulador_vpl_proyecto_actual.ps1" -Raiz "%RAIZ%"

:otra
echo.
echo Guarda tus cambios y presiona una tecla para probar de nuevo, o cierra la ventana.
pause >nul
goto probar

:sin_gcc
echo No se encontro gcc. Revisa el Paso 2 del README.

:fin
pause
