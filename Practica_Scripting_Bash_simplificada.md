# Pràctica de Scripting Bash -- SOX

**Autor:** Unai Ezquerra López\
**Data:** 16/12/2026

## Preparació de l'entorn

He creat una carpeta per guardar els scripts al servidor Ubuntu.

## Bloc 1. Scripts bàsics i control de flux

### Exercici 1.1 -- check_root.sh

He creat el script `check_root.sh` per comprovar si l'usuari té permisos de superusuari.

![Captura 1](img/captura1.1.png)

He executat el script sense permisos de root i he comprovat que retorna el codi 1.

![Captura 2](captura2.2.png)

He executat el script amb root i he comprovat que mostra l'usuari, el directori de treball i el codi 0.

![Captura 3](captura3.3.png)

### Exercici 1.2 -- check_space.sh

He creat un script que valida el directori i calcula l'espai que ocupa.

![Captura 4](captura4.4.png)

He comprovat que sense arguments retorna el codi 1.

![Captura 5](captura5.5.png)

He introduït un directori inexistent i he comprovat que retorna el codi 2.

![Captura 6](captura6.6.png)

He comprovat que calcula l'espai ocupat per `/etc` amb `du -sh` i retorna 0.

![Captura 7](captura7.7.png)

Nota: `du -sh` mostra unitats llegibles, tot i que el missatge de l'enunciat indica bytes.

## Bloc 2. Gestió d'usuaris i grups

### Exercici 2.1 -- crea_usuari.sh

He creat un script que automatitza la creació d'usuaris i comprova els permisos, els arguments i si l'usuari ja existeix.

![Captura 8](captura8.8.png)

He comprovat que necessita permisos de superusuari.

![Captura 9](captura9.9.png)

He comprovat que necessita exactament dos arguments.

![Captura 10](captura10.10.png)

He creat l'usuari alumne01 amb una contrasenya de prova.

![Captura 11](captura11.11.png)

He intentat crear el mateix usuari i he comprovat que detecta el duplicat.

![Captura 12](captura12.12.png)

He verificat l'UID, el GID i el directori personal de l'usuari.

![Captura 13](captura13.13.png)

### Exercici 2.2 -- alta_massiva.sh

He creat un fitxer amb quatre usuaris i contrasenyes fictícies separats per dos punts.

![Captura 14](captura14.14.png)

He creat la funció `processar_usuari` i un bucle `while read` que llegeix el fitxer línia per línia.

![Captura 15](captura15.15.png)

He comprovat que el script necessita permisos de root.

![Captura 16](captura16.16.png)

He comprovat que valida l'existència del fitxer.

![Captura 17](captura17.17.png)

He executat l'alta massiva dels tres usuaris nous i he comprovat que detecta el duplicat i processa quatre línies.

![Captura 18](captura18.18.png)

He comprovat que els quatre usuaris estan registrats al sistema.

![Captura 19](capturas19.19.png)

He verificat que cada usuari disposa del seu directori personal.

![Captura 20](captura20.20.png)

## Bloc 3. Automatització d'accions i manteniment

### Exercici 3.1 -- backup_servidor.sh

He creat un script que automatitza les còpies de seguretat amb la data i hora al nom del fitxer.

![Captura 21](captura21.21.png)

He comprovat que necessita dos arguments: origen i destinació.

![Captura 22](captura22.22.png)

He comprovat que detecta un directori d'origen inexistent.

![Captura 23](captura23.23.png)

He realitzat una còpia de `/etc` i he comprovat que crea el directori de destinació si no existeix.

![Captura 24](captura24.24.png)

He comprovat que el fitxer comprimit conté la data i hora al nom.

![Captura 25](captura25.25.png)

He comprovat el contingut del fitxer comprimit.

![Captura 26](captura26.26.png)

### Exercici 3.2 -- manteniment_sistema.sh

He creat un script que automatitza la neteja de fitxers temporals i registra les accions amb data i hora.

![Captura 27](captura27.27.png)

A la segona part he configurat la comprovació del disc, l'alerta del 80% i el comentari amb la línia de cron.

![Captura 28](captura28.28.png)

He creat un fitxer temporal de prova i he modificat la seva data perquè tingui una antiguitat de deu dies.

![Captura 29](captura29.29.png)

He executat el manteniment a la màquina virtual de pràctiques.

He comprovat que el fitxer temporal antic s'ha eliminat.

![Captura 30](captura30.30.png)

He consultat el registre per comprovar les accions amb la data i hora corresponents.

![Captura 31](captura31.31.png)

He comprovat l'espai ocupat de la partició arrel i l'he comparat amb el registre.

![Captura 32](captura32.32.png)

He configurat una tasca programada per executar el manteniment cada diumenge a les 02:00 hores.

![Captura 33](captura33.33.png)

He verificat que la tasca programada està guardada al crontab de root.

![Captura 34](captura34.34.png)

He comprovat l'estat del servei cron.

![Captura 35](captura35.35.png)

## Comprovació final

He comprovat que els sis scripts estan creats i tenen permisos d'execució.

![Captura 36](captura36.36.png)

He comprovat la sintaxi dels sis scripts amb la comanda `bash -n`.

![Captura 37](captura37.37.png)

## Conclusió

Amb aquesta pràctica he après a crear scripts Bash per automatitzar diferents tasques d'administració d'un servidor Linux. He treballat amb variables, condicionals, funcions, bucles, arguments i codis de retorn. També he après a automatitzar la creació d'usuaris, realitzar còpies de seguretat i programar tasques de manteniment amb cron. Considero que aquestes eines són molt útils perquè permeten estalviar temps i facilitar l'administració dels sistemes.
