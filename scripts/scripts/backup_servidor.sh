#!/bin/bash
# Descripcio: Realitza copies de seguretat.
# Autor: Unai Ezquerra Lopez
# Data: 16/12/2026

if [ "$#" -ne 2 ]; then
    echo "Ús: ./backup_servidor.sh <origen> <desti>"
    exit 1
fi
origen="$1"
desti="$2"
if [ ! -d "$origen" ]; then
    echo "Error: El directori d'origen no existeix."
    exit 2
fi
if [ ! -d "$desti" ]; then
    mkdir -p "$desti" || exit 3
fi
data=$(date +%Y%m%d_%H%M%S)
nom_backup="backup_${data}.tar.gz"
if tar -czf "$desti/$nom_backup" -C "$origen" .; then
    echo "Còpia de seguretat creada correctament."
    echo "Ubicació: $desti/$nom_backup"
    exit 0
else
    echo "Error en crear la còpia de seguretat."
    exit 3
fi
