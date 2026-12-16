#!/bin/bash
# Descripcio: Automatitza el manteniment del sistema.
# Autor: Unai Ezquerra Lopez
# Data: 16/12/2026

fitxer_log="/var/log/manteniment_sox.log"
if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Cal executar l'script com a root."
    exit 1
fi
registrar_log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$fitxer_log"
}
registrar_log "Inici del manteniment del sistema."
registrar_log "Netejant fitxers temporals de més de 7 dies."
if resultat=$(find /tmp -type f -mtime +7 -delete 2>&1); then
    registrar_log "Neteja de fitxers temporals finalitzada."
else
    registrar_log "[ERROR] Error durant la neteja."
fi
if [ -n "$resultat" ]; then
    while IFS= read -r linia; do
        registrar_log "$linia"
    done <<< "$resultat"
fi
us_disc=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')
registrar_log "Ús actual del disc: $us_disc%"
if [ "$us_disc" -gt 80 ]; then
    registrar_log "[ALERTA] Espai en disc ocupat per sobre del 80% (Ús actual: $us_disc%)"
fi
registrar_log "Manteniment del sistema finalitzat."
exit 0
# Crontab de root: cada diumenge a les 02:00
# 0 2 * * 0 /usr/local/sbin/manteniment_sistema.sh
