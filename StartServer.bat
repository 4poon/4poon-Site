@echo off
cd /d C:\Users\GIGABYTE\Desktop\www\bootstrap.5.3
echo Запуск первого окна...
powershell -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoExit -Command \"cd ''C:\Users\GIGABYTE\Desktop\www\bootstrap.5.3''; npm start\"'"
timeout /t 2 /nobreak >nul
echo Запуск второго окна...
powershell -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoExit -Command \"cd ''C:\Users\GIGABYTE\Desktop\www\bootstrap.5.3''; .\cloudflared-windows-amd64.exe tunnel --url http://localhost:3000 --protocol http2\"'"
pause