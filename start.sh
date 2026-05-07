#!/usr/bin/env bash
# Script de pornire pentru Linux/macOS

set -e

# Navighează în directorul scriptului
cd "$(dirname "$0")"

# Creare mediu virtual dacă nu există
if [ ! -d ".venv" ]; then
    echo "Creare mediu virtual .venv..."
    python3 -m venv .venv
fi

# Activare mediu virtual
source .venv/bin/activate

# Instalare pipreqs pentru a genera requirements.txt automat
pip install --upgrade pip
pip install pipreqs

# Generare requirements.txt (force pentru a suprascrie)
echo "Generare automată requirements.txt..."
pipreqs . --force --ignore .venv

# Adaugă dependențe runtime pe care pipreqs le poate omite
echo "python-multipart" >> requirements.txt

# Instalare/Actualizare dependențe
echo "Verificare dependențe..."
pip install -r requirements.txt

echo "Pornire server backend..."
cd backend
uvicorn main:app --reload --host 0.0.0.0 --port 8000
