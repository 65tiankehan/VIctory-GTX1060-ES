@echo off
rem Sube el shader heap del driver NVIDIA de 512 MiB a 1024 MiB para evitar crash 0x887A0005.
rem Ejecutar UNA sola vez: clic derecho -> Ejecutar como administrador.
net session >nul 2>&1
if errorlevel 1 (
    echo Ejecuta este archivo con clic derecho -^> "Ejecutar como administrador".
    pause
    exit /b 1
)
"%~dp0vodka.exe" nvprofile
echo.
echo Listo. Ya podes abrir Jugar-PascalVODKA-GTX1060-1Clic.cmd normalmente (sin administrador).
pause