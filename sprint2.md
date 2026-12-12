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

Se generó un par de llaves SSH desde la máquina virtual gráfica Manjaro. Después se copió la llave pública a Ubuntu Server y se comprobó que era posible establecer una conexión sin ingresar la contraseña. También se actualizaron los paquetes del sistema y se verificó la versión del kernel instalado.

**Comandos utilizados:**

```bash
ssh-keygen -t ed25519 -C "jaider-g09"
ssh-copy-id jaider@192.168.56.20
ssh jaider@192.168.56.20
sudo apt update
sudo apt upgrade -y
uname -r
```

**Evidencias:**

![Punto 4 - SSH sin contraseña](<consola/Punto4_Captura1_SSH_Sin_Contrasena.png>)

![Punto 4 - Kernel actualizado](<consola/Punto4_Captura2_Kernel_Actualizado.png>)

---

## 5. Script gráfico

En Manjaro se desarrolló un script en Bash llamado `gestionar_archivos.sh`, diseñado para gestionar archivos mediante un menú de opciones.

El programa permite mostrar los archivos de una carpeta, crear un archivo y consultar la fecha y hora del sistema. Para su desarrollo se utilizaron funciones, condicionales `if`, ciclos y comentarios.

También se creó un lanzador con extensión `.desktop` para ejecutar el programa desde el menú de aplicaciones.

**Archivo:** `gestionar_archivos.sh`

**Evidencias:**

![Punto 5 - Código Bash](<consola/Punto5_Captura1_Codigo_Bash.png>)

![Punto 5 - Programa gráfico](<consola/Punto5_Captura2_Programa_Grafico.png>)

---

## 6. Script de consola

En Ubuntu Server se desarrolló un script de Bash llamado `respaldo.sh`, cuya función es realizar copias de seguridad del directorio `/srv/proyecto`.

El programa recibe un argumento opcional para asignar el nombre del respaldo, valida los argumentos ingresados, crea un archivo comprimido y muestra mensajes indicando si la operación se realizó correctamente. Cuando ocurre un error, devuelve un código de salida distinto de cero.

**Archivo:** `respaldo.sh`

**Comandos utilizados:**

```bash
bash -n /srv/proyecto/respaldo.sh
chmod +x /srv/proyecto/respaldo.sh
/srv/proyecto/respaldo.sh prueba_sprint2
tar -tzf /tmp/respaldos/prueba_sprint2.tar.gz | head
```

También se comprobó la validación de errores utilizando más argumentos de los permitidos.

**Evidencias:**

![Punto 6 - Código del respaldo](<consola/Punto6_Captura1_Codigo_Respaldo.png>)

![Punto 6 - Respaldo funcionando](<consola/Punto6_Captura2_Respaldo_Funcionando.png>)

![Punto 6 - Validación de errores](<consola/Punto6_Captura3_Validacion_Error.png>)

---

## 7. Administración de procesos

Se utilizaron diferentes comandos para consultar y administrar los procesos del sistema Linux.

Se revisaron los procesos mediante `ps`, `top`, `pstree` y `pgrep`. También se realizaron pruebas de finalización de procesos con `kill` y `pkill`, y se modificó la prioridad de ejecución utilizando `nice` y `renice`.

Además, se identificaron los estados de procesos R (ejecución), S (suspendible), T (detenido) y Z (zombi). Finalmente, se consultó información del sistema mediante el directorio `/proc`.

**Comandos utilizados:**

```bash
ps aux
top
pstree -p
pgrep -a sleep
kill
pkill
nice
renice
ps -o pid,ppid,stat,cmd
ls /proc
cat /proc/cpuinfo
cat /proc/meminfo
```

**Evidencias:**

![Punto 7 - Árbol de procesos](<consola/Punto7_Captura1_Arbol_Procesos.png>)

![Punto 7 - Pgrep](<consola/Punto7_Captura2_Pgrep.png>)

![Punto 7 - Top](<consola/Punto7_Captura3_Top.png>)

![Punto 7 - Estado S](<consola/Punto7_Captura4_Estado_S.png>)

![Punto 7 - Estado T](<consola/Punto7_Captura5_Estado_T.png>)

![Punto 7 - Estado R](<consola/Punto7_Captura6_Estado_R.png>)

![Punto 7 - Estado Z](<consola/Punto7_Captura7_Estado_Z.png>)

![Punto 7 - Nice y Renice](<consola/Punto7_Captura8_Nice_Renice.png>)

![Punto 7 - Información de Proc](<consola/Punto7_Captura9_Informacion_Proc.png>)

---

## 8. Docker Engine

Se instaló Docker Engine en Ubuntu Server utilizando el repositorio oficial de Docker. Se habilitó el servicio para que iniciara automáticamente y se agregó el usuario `jaider` al grupo `docker` para poder ejecutar comandos sin utilizar `sudo`.

Se verificó el funcionamiento de Docker ejecutando el contenedor de prueba `hello-world`. También se consultó la versión instalada y se revisó la información relacionada con el almacenamiento de Docker.

**Comandos utilizados:**

```bash
sudo systemctl enable --now docker
sudo usermod -aG docker jaider
docker run hello-world
docker --version
docker info
docker system df
```

**Evidencias:**

![Punto 8 - Docker activo](<consola/Punto8_Captura1_Docker_Activo.png>)

![Punto 8 - Docker sin sudo](<consola/Punto8_Captura2_Docker_Sin_Sudo.png>)

![Punto 8 - Hello World](<consola/Punto8_Captura3_Hello_World.png>)

![Punto 8 - Versión de Docker](<consola/Punto8_Captura4_Version_Docker.png>)

![Punto 8 - Almacenamiento](<consola/Punto8_Captura5_Almacenamiento.png>)

![Punto 8 - Almacenamiento adicional](<consola/Punto8_Captura5.1_Almacenamiento.png>)

---

## Video de demostración del Sprint 2

**Duración:** 4 minutos 

**Estudiante:** Jaider Stiven Valencia Orobio.

**Enlace:** [**Ver video de demostración del Sprint 2**](https://youtu.be/opGzMmbgu3M)

En este video muestro el desarrollo de los ocho puntos del Sprint 2, incluyendo la administración de usuarios y permisos, la configuración del firewall, las conexiones SSH, los scripts en Bash, la administración de procesos y la instalación y funcionamiento de Docker.

### Reproducir video

<iframe
  width="100%"
  height="400"
  src="https://www.youtube.com/embed/opGzMmbgu3M"
  title="Sprint 2 - Sistemas Operativos - Grupo 09"
  frameborder="0"
  allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
  allowfullscreen>
</iframe>

---


## Conclusión

Durante este segundo sprint pude practicar diferentes tareas de administración de sistemas Linux. Aprendí a configurar usuarios, grupos y permisos, controlar conexiones mediante el firewall, establecer conexiones SSH y administrar procesos.

También desarrollé scripts en Bash para automatizar tareas y trabajé con Docker Engine para conocer su instalación y funcionamiento.

Con estas actividades reforcé los conocimientos sobre Linux y adquirí más experiencia utilizando la terminal y administrando servicios.

---



**Jaider Stiven Valencia Orobio**  
Universidad del Valle — Sede Yumbo
