@echo off
REM Script de pornire pentru Windows

cd /d "%~dp0"

REM Creare mediu virtual dacă nu există
if not exist ".venv" (
    echo Creare mediu virtual .venv...
    python -m venv .venv
)

REM Activare mediu virtual
call .venv\Scripts\activate

REM Instalare pipreqs pentru a genera requirements.txt automat
python -m pip install --upgrade pip
pip install pipreqs

REM Generare requirements.txt (force pentru a suprascrie)
echo Generare automata requirements.txt...
pipreqs . --force --ignore .venv

REM Adaugare dependente runtime pe care pipreqs le poate omite
echo python-multipart >> requirements.txt

REM Instalare/Actualizare dependente
echo Verificare dependente...
pip install -r requirements.txt

echo Pornire server backend...
cd backend
uvicorn main:app --reload --host 0.0.0.0 --port 8000
pause
