@echo off
chcp 65001 >nul
title VIctory-GTX1060-ES - Launcher Pro (Olas 1-8)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Launcher-VIctory-GTX1060.ps1"
if errorlevel 1 pause
