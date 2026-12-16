@echo off
cd /d "%~dp0"
start "Web Lost Found" cmd /k "..\venv\Scripts\python.exe app.py"
timeout /t 6 >nul
start "Link Cloudflare" cmd /k "cloudflared tunnel --protocol http2 --url http://127.0.0.1:5000"