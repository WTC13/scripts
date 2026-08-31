#!/bin/bash

# Garante que estamos na pasta onde o script .sh está guardado
cd "$(dirname "$0")"

echo "Iniciando o Painel de Diagnóstico de Rede no Linux..."

# Executa o script usando o Python 3
python3 ips.py