@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
  echo Creation de l'environnement Python...
  python -m venv .venv
  if errorlevel 1 goto python_error
)

echo Verification des dependances FastAPI...
call ".venv\Scripts\python.exe" -m pip install --disable-pip-version-check -r requirements.txt
if errorlevel 1 goto dependency_error

start "Apercu Livre Express" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://127.0.0.1:8000'"
echo Le site est disponible sur http://127.0.0.1:8000
echo Garde cette fenetre ouverte. Ferme-la pour arreter le serveur.
call ".venv\Scripts\python.exe" -m uvicorn main:app --reload --host 127.0.0.1 --port 8000
goto end

:python_error
echo Python est introuvable. Installe Python 3 depuis python.org puis relance ce fichier.
pause
goto end

:dependency_error
echo Impossible d'installer FastAPI. Verifie ta connexion puis relance ce fichier.
pause

:end
endlocal
