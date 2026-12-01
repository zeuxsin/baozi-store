@echo off
cd /d "%~dp0"
if exist data rmdir /s /q data
echo Banco apagado. Na proxima execucao os IDs comecam em 1.
pause
