@echo off
rem Starts NexMoney on this laptop at http://127.0.0.1:8000
set PHPRC=C:\Users\NISHAF\php
cd /d "%~dp0"
"%LOCALAPPDATA%\Microsoft\WinGet\Packages\PHP.PHP.NTS.8.5_Microsoft.Winget.Source_8wekyb3d8bbwe\php.exe" artisan serve --host=127.0.0.1 --port=8000
