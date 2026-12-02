#!/usr/bin/env bash
# Skrip inisialisasi Git dan unggah ke repositori GitHub
# Cara pakai:
#   1. Buat repositori baru bernama 'pjbl-flipped-classroom-quasi-exp' di GitHub (tanpa README/LICENSE awal)
#   2. Jalankan: bash push_to_github.sh https://github.com/USERNAME/pjbl-flipped-classroom-quasi-exp.git

set -e

if [ -z "$1" ]; then
  echo "Penggunaan: bash push_to_github.sh <URL_REPOSITORI_GITHUB>"
  exit 1
fi

REPO_URL="$1"

git init
git branch -M main
git add .
git commit -m "Initial commit: dataset teranonimkan, protokol, dan skrip analisis kuasi-eksperimen PjBL-FC"
git remote add origin "$REPO_URL"
git push -u origin main

echo "Berhasil diunggah ke GitHub: $REPO_URL"
