#!/usr/bin/env bash
#
# 01_recon_nmap.sh — Reconhecimento do alvo com Nmap
# Uso: ./01_recon_nmap.sh <IP_DO_ALVO>
# Exemplo: ./01_recon_nmap.sh 192.168.56.102
#
# AVISO: Use apenas em ambiente de laboratório autorizado.

set -euo pipefail

ALVO="${1:-192.168.56.102}"
SAIDA="../images/nmap_scan.txt"

echo "[*] Iniciando varredura em ${ALVO}..."
echo "[*] Testando conectividade..."
ping -c 2 "${ALVO}" >/dev/null && echo "[+] Alvo responde." || { echo "[-] Alvo inacessivel."; exit 1; }

echo "[*] Varredura de portas e versoes de servico (pode demorar)..."
nmap -sV -p- "${ALVO}" -oN "${SAIDA}"

echo "[+] Concluido. Resultado salvo em ${SAIDA}"
