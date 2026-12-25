@echo off
rem Double-click to rebuild the pages.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1"
if not "%1"=="nopause" pause
