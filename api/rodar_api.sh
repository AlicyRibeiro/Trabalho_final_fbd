#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

if [ ! -d "venv" ]; then
    echo "Criando ambiente virtual (venv) e instalando dependências..."
    python3 -m venv venv
    ./venv/bin/pip install --upgrade pip
    ./venv/bin/pip install -r requirements.txt
fi

if [ ! -f ".env" ]; then
    echo "AVISO: Arquivo .env não encontrado! Copie .env.example para .env e configure o banco."
    exit 1
fi

echo "Iniciando API em http://127.0.0.1:8000/docs ..."
exec ./venv/bin/uvicorn app.main:app --reload
