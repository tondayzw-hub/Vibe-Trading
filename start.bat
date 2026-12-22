@echo off
rem Start Vibe-Trading locally and open it in the browser.
cd /d "%~dp0"

if not exist ".venv\Scripts\vibe-trading.exe" (
  echo Vibe-Trading is not installed in .venv yet. Run these first:
  echo   python -m venv .venv
  echo   .venv\Scripts\python.exe -m pip install -e .
  pause
  exit /b 1
)

if not exist "frontend\dist\index.html" (
  echo The web page is not built yet. Run these first:
  echo   cd frontend
  echo   npm ci
  echo   npm run build
  pause
  exit /b 1
)

rem Open the browser once the server accepts connections (waits up to 2 minutes).
start "" /b powershell -NoProfile -WindowStyle Hidden -Command "for($i=0;$i -lt 120;$i++){try{(New-Object Net.Sockets.TcpClient('127.0.0.1',8899)).Close();Start-Process 'http://localhost:8899';break}catch{Start-Sleep 1}}"

echo Vibe-Trading is starting. Close this window to stop it.
".venv\Scripts\vibe-trading.exe" serve --port 8899
pause
