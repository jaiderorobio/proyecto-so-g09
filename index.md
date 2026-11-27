# Proyecto de Sistemas Operativos — Grupo 09

## Sprint 1: Instalación y configuración de máquinas virtuales

**Universidad:** Universidad del Valle — Sede Yumbo  
**Programa:** Tecnología en Desarrollo de Software  
**Asignatura:** Sistemas Operativos  
**Estudiante:** Jaider Stiven Valencia Orobio  
**Grupo:** 09  
**Código del grupo:** YD09-6DBT  
**Fecha:** 27 de noviembre de 2026  

---

## 1. Introducción

En el Sprint 1 se instalaron y configuraron dos sistemas operativos utilizando Oracle VirtualBox:

- Manjaro Linux con entorno gráfico XFCE.
- Ubuntu Server con interfaz de consola.

El objetivo fue instalar las máquinas, configurar sus particiones, verificar las herramientas necesarias, establecer una red interna y comprobar la comunicación mediante ping y SSH.

Se recopilaron 29 capturas como evidencia de las actividades realizadas.

## 2. Características de las máquinas virtuales

| Característica | Manjaro | Ubuntu Server |
|---|---|---|
| Nombre | g09-grafica | g09-consola |
| Sistema operativo | Manjaro XFCE | Ubuntu Server 26.04.1 LTS |
| Procesadores | 2 | 2 |
| Memoria RAM | 4096 MB | 3072 MB |
| Disco virtual | 35 GB | 25 GB |
| Usuario | jaider | jaider |
| Adaptador 1 | NAT | NAT |
| Adaptador 2 | Red interna | Red interna |
| Nombre de la red | so-g09 | so-g09 |
| IP interna | 192.168.56.10 | 192.168.56.20 |

---

## 3. Instalación de Manjaro

Se creó la máquina virtual g09-grafica y se instaló Manjaro Linux con entorno XFCE.

Durante la instalación se configuraron el disco virtual, las particiones, el usuario y el nombre del equipo.

### 3.1. Particionado de Manjaro

![01 - Particiones de Manjaro](grafico/01-manjaro-particiones.png)

### 3.2. Resumen de instalación

![02 - Resumen de instalación de Manjaro](grafico/02-manjaro-resumen.png)

### 3.3. Instalación completada

![03 - Instalación completada de Manjaro](grafico/03-manjaro-instalacion-completada.png)

### 3.4. Verificación del usuario, código y fecha

Se verificaron el usuario, el nombre del equipo, el código del grupo y la fecha.

Comandos utilizados: `whoami`, `hostname`, `cat ~/codigo_sprint1.txt` y `date`.

![04 - Código y fecha en Manjaro](grafico/04-manjaro-codigo-fecha.png)

### 3.5. Verificación de particiones con lsblk

Comando utilizado: `lsblk -f`.

![05 - lsblk en Manjaro](grafico/05-manjaro-particiones-lsblk.png)

### 3.6. Verificación del espacio disponible

Comando utilizado: `df -h`.

![06 - df -h en Manjaro](grafico/06-manjaro-df-h.png)

### 3.7. Verificación del montaje de particiones

Comando utilizado: `cat /etc/fstab`.

![07 - fstab de Manjaro](grafico/07-manjaro-fstab.png)

---

## 4. Aplicaciones de Manjaro

Se instalaron o verificaron las herramientas solicitadas para el entorno gráfico.

### 4.1. Programas instalados

![08 - Programas de Manjaro](grafico/08-manjaro-programas-instalados.png)

### 4.2. Navegadores web

Se verificó el funcionamiento de Firefox y Chromium.

![09 - Dos navegadores en Manjaro](grafico/09-manjaro-dos-navegadores.png)

### 4.3. Editores de texto

Se verificaron Mousepad y Geany.

![10 - Dos editores en Manjaro](grafico/10-manjaro-dos-editores.png)

---

## 5. Instalación de Ubuntu Server

Se creó la máquina virtual g09-consola y se instaló Ubuntu Server 26.04.1 LTS.

Durante la instalación se configuraron las particiones, el usuario jaider, el nombre del equipo y el servicio OpenSSH.

### 5.1. Particionado de Ubuntu

Se organizaron las particiones para el sistema raíz, intercambio, directorio /var y directorio /home.

![12 - Particiones de Ubuntu](consola/12-ubuntu-particiones.png)

### 5.2. Instalación completada

![13 - Instalación completada de Ubuntu](consola/13-ubuntu-instalacion-completada.png.png)

### 5.3. Verificación de particiones

Comando utilizado: `lsblk -f`.

![14 - lsblk de Ubuntu](consola/14-ubuntu-lsblk.png)

### 5.4. Verificación del almacenamiento

Comando utilizado: `df -h`.

![15 - df -h de Ubuntu](consola/15-ubuntu-df-h.png)

### 5.5. Verificación de fstab

Comando utilizado: `cat /etc/fstab`.

![16 - fstab de Ubuntu](consola/16-ubuntu-fstab.png)

### 5.6. Verificación del usuario, código y fecha

Se verificaron el usuario jaider, el nombre g09-consola y el código del grupo.

![18 - Código y fecha de Ubuntu](consola/18-ubuntu-codigo-fecha.png)

---

## 6. Herramientas y servicios de Ubuntu

Se instalaron o verificaron las siguientes herramientas:

- make
- rsync
- curl
- git
- wget

Comando utilizado: `sudo apt install -y make rsync curl git wget`.

### 6.1. Herramientas instaladas

![17 - Herramientas de Ubuntu](consola/17-ubuntu-herramientas.png.png)

### 6.2. Servicio SSH

Se verificó el funcionamiento del servicio OpenSSH.

Comando utilizado: `systemctl is-active ssh`.

El resultado fue `active`.

![19 - Servicio SSH y configuración de red](consola/19-ubuntu-ssh-red.png)

---

## 7. Configuración de red entre las máquinas

Las dos máquinas virtuales se configuraron con dos adaptadores:

1. NAT para acceder a Internet.
2. Red interna para permitir la comunicación entre Manjaro y Ubuntu.

En VirtualBox, la red interna se configuró con el nombre `so-g09`.

### 7.1. Configuración del adaptador de Manjaro

![21 - Adaptador de red de Manjaro](grafico/21-manjaro-adaptador2.png)

### 7.2. Configuración del adaptador de Ubuntu

![20 - Adaptador de red de Ubuntu](consola/20-ubuntu-adaptador2.png)

### 7.3. Direcciones IP de la red interna

| Máquina | Interfaz | Dirección IP |
|---|---|---|
| Manjaro | enp0s8 | 192.168.56.10/24 |
| Ubuntu | enp0s8 | 192.168.56.20/24 |

### 7.4. Dirección IP inicial de Ubuntu

Se configuró la dirección 192.168.56.20/24 en la interfaz enp0s8.

![22 - Dirección IP interna de Ubuntu](consola/22-ubuntu-ip-interna.png)

### 7.5. Configuración permanente de Manjaro

Se utilizó NetworkManager mediante el comando `nmcli` para mantener la dirección IP de Manjaro.

Dirección configurada: 192.168.56.10/24.

![26 - Dirección IP permanente de Manjaro](grafico/26-manjaro-ip-permanente.png)

### 7.6. Configuración permanente de Ubuntu

Se utilizó Netplan para configurar la dirección IP de Ubuntu.

Dirección configurada: 192.168.56.20/24.

![27 - Dirección IP permanente de Ubuntu](consola/27-ubuntu-ip-permanente.png)

### 7.7. Comprobación después del reinicio

Se reinició Ubuntu y se verificó que conservara su dirección IP interna.

![28 - Red de Ubuntu después del reinicio](consola/28-ubuntu-red-tras-reinicio.png)

---

## 8. Pruebas de conectividad

Se realizaron pruebas de ping entre las dos máquinas.

### 8.1. Desde Manjaro hacia Ubuntu

Comando utilizado: `ping -c 4 192.168.56.20`.

![23 - Ping de Manjaro hacia Ubuntu](grafico/23-manjaro-ping-ubuntu.png)

### 8.2. Desde Ubuntu hacia Manjaro

Comando utilizado: `ping -c 4 192.168.56.10`.

![24 - Ping de Ubuntu hacia Manjaro](consola/24-ubuntu-ping-manjaro.png)

**Resultado:** las pruebas confirmaron la comunicación entre los dos sistemas sin pérdida de paquetes.

---

## 9. Conexión SSH entre Manjaro y Ubuntu

Desde Manjaro se realizó una conexión remota hacia Ubuntu Server.

Comando utilizado: `ssh jaider@192.168.56.20`.

Después de conectarse, se verificaron:

- El usuario remoto mediante `whoami`.
- El nombre del equipo mediante `hostname`.
- El código del grupo mediante `cat ~/codigo_sprint1.txt`.

La conexión fue exitosa y permitió acceder a Ubuntu desde Manjaro.

![25 - Conexión SSH desde Manjaro a Ubuntu](grafico/25-manjaro-ssh-ubuntu.png)

---

## 10. Instantáneas de VirtualBox

Se crearon instantáneas llamadas `instalacion-limpia` para conservar un punto de recuperación de las máquinas virtuales.

### 10.1. Instantánea de Manjaro

![11 - Instantánea de Manjaro](grafico/11-manjaro-instantanea.png)

### 10.2. Instantánea de Ubuntu

![29 - Instantánea de Ubuntu](consola/29-ubuntu-instantanea.png)

---

## 11. Resumen de resultados

| Actividad | Resultado |
|---|---|
| Instalación de Manjaro | Completada |
| Instalación de Ubuntu Server | Completada |
| Configuración de particiones | Verificada |
| Instalación de herramientas | Verificada |
| Red interna so-g09 | Configurada |
| Direcciones IP permanentes | Configuradas |
| Ping en ambos sentidos | Exitoso |
| Conexión SSH | Exitosa |
| Instantáneas de VirtualBox | Creadas |
| Capturas de evidencia | 29 |

---

## 12. Evidencias completas

Las 29 capturas utilizadas en esta documentación están almacenadas en el repositorio.

- [Ver las 15 capturas de Manjaro](https://github.com/jaiderorobio/proyecto-so-g09/tree/main/grafico)
- [Ver las 14 capturas de Ubuntu](https://github.com/jaiderorobio/proyecto-so-g09/tree/main/consola)
- [Ver el plan de trabajo](https://github.com/jaiderorobio/proyecto-so-g09/tree/main/plan)
- [Ver el repositorio completo](https://github.com/jaiderorobio/proyecto-so-g09)

---

## 13. Conclusiones

Durante el Sprint 1 se instalaron y configuraron correctamente Manjaro Linux y Ubuntu Server mediante Oracle VirtualBox.

Se verificaron las particiones del disco, el espacio disponible, las herramientas y los servicios básicos de cada sistema operativo.

También se configuró una red interna con direcciones IP permanentes y se comprobó la comunicación entre las máquinas mediante ping y SSH.

Finalmente, se crearon instantáneas de seguridad para conservar las instalaciones y continuar con las siguientes actividades del proyecto.

El resultado fue un entorno virtual funcional y preparado para los siguientes sprints.

---

**Proyecto de Sistemas Operativos — Grupo 09**  
**Jaider Stiven Valencia Orobio**  
**Universidad del Valle — Sede Yumbo**una
