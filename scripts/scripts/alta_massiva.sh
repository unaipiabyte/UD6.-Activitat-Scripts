#!/bin/bash
# Descripcio: Crea usuaris de manera massiva.
# Autor: Unai Ezquerra Lopez
# Data: 16/12/2026

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Cal executar l'script com a root."
    exit 1
fi
if [ "$#" -ne 1 ] || [ ! -f "$1" ]; then
    echo "Error: Cal indicar un fitxer existent."
    exit 2
fi
total=0
processar_usuari() {
    local usuari="$1"
    local contrasenya="$2"
    if [ -z "$usuari" ] || [ -z "$contrasenya" ]; then
        echo "Error: Linia no valida."
    elif id "$usuari" &>/dev/null; then
        echo "L'usuari $usuari ja existeix."
    else
        if useradd -m -s /bin/bash "$usuari" &&
            echo "$usuari:$contrasenya" | chpasswd; then
            echo "Usuari $usuari creat correctament."
        else
            echo "Error en crear l'usuari $usuari."
        fi
    fi
}
while IFS=: read -r usuari contrasenya ||
    [ -n "$usuari$contrasenya" ]; do
    processar_usuari "$usuari" "$contrasenya"
    total=$((total + 1))
done < "$1"
echo "Total de línies processades: $total"
exit 0
