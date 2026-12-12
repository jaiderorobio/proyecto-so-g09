 <link rel="stylesheet" href="estilos.css">

# Sprint 2 — Servicios: seguridad, scripts y Docker

**Estudiante:** Jaider Stiven Valencia Orobio  
**Grupo:** 09  
**Código:** YD09-WFJG  
**Periodo:** 2026-2

[Volver al inicio](index.html) | [Ver repositorio](https://github.com/jaiderorobio/proyecto-so-g09)

---

## Introducción

En este segundo sprint trabajé en la administración y configuración de servicios en Linux, utilizando principalmente Ubuntu Server y Manjaro.

Durante el desarrollo configuré usuarios, grupos y permisos, activé el firewall, establecí conexiones SSH mediante llaves y actualicé el sistema.

También desarrollé dos scripts en Bash, practiqué la administración de procesos e instalé Docker Engine para comprobar su funcionamiento.

A continuación, presento los ocho puntos desarrollados y sus respectivas evidencias.

---

## 1. Usuarios y grupo

Se creó el grupo `proyecto` y se configuró el directorio `/srv/proyecto`. Se asignaron los permisos correspondientes para que el usuario principal pudiera acceder y trabajar en la carpeta, mientras que el usuario visitante tuviera el acceso restringido.

**Comandos utilizados:**

```bash
sudo groupadd proyecto
sudo usermod -aG proyecto jaider
sudo chown root:proyecto /srv/proyecto
sudo chmod 2770 /srv/proyecto
id jaider
getent group proyecto
ls -ld /srv/proyecto
```

**Evidencias:**

![Evidencia 1 - Creación del grupo y permisos de carpeta](<consola/Evidencia 1 – Creación del grupo y permisos de carpeta.png>)

![Evidencia 2 - Acceso permitido y denegado](<consola/Evidencia 2 - Acceso permitido y denegado.png>)

---

## 2. Sudo y permisos

Se comprobó que el usuario principal tuviera permisos de administrador y que el usuario visitante no pudiera ejecutar comandos con `sudo`. También se realizaron pruebas con `chmod` y `chown` para modificar los permisos y el propietario de un archivo.

**Comandos utilizados:**

```bash
sudo whoami
sudo -u visitante sudo whoami
chmod 640 /tmp/archivo_permisos.txt
chown jaider:proyecto /tmp/archivo_permisos.txt
ls -l /tmp/archivo_permisos.txt
```

En Ubuntu Server, el grupo utilizado para los permisos administrativos es `sudo`.

**Evidencias:**

![Punto 2 - Usuarios y Sudo](<consola/Punto2_Captura1_Usuarios_Sudo.png>)

![Punto 2 - Chmod y Chown](<consola/Punto2_Captura2_Chmod_Chown.png>)

---

## 3. Firewall

Se activó el firewall UFW, configurando el bloqueo de conexiones entrantes por defecto y permitiendo las conexiones salientes. Se permitió el acceso SSH y se comprobó el funcionamiento del puerto 8080: primero se verificó que estuviera bloqueado y posteriormente se habilitó para permitir la conexión desde la máquina gráfica.

**Comandos utilizados:**

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow OpenSSH
sudo ufw enable
sudo ufw status verbose
sudo ufw allow 8080/tcp
```

**Evidencias:**

![Punto 3 - Firewall activo](<consola/Punto3_Captura1_Firewall_Activo.png>)

![Punto 3 - Puerto 8080 bloqueado](<consola/Punto3_Captura2_Puerto8080_Bloqueado.png>)

![Punto 3 - Puerto 8080 permitido](<consola/Punto3_Captura3_Puerto8080_Permitido.png>)

---

## 4. Llave SSH y actualización

Se generó un par de llaves SSH desde la máquina virtual gráfica Manjaro. Después se copió la llave pública a Ubuntu Server y se comprobó que era posible establecer una conexión sin ingresar la contraseña. También se actualizaron los paquetes del
