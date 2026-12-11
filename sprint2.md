# Sprint 2 – Servicios: seguridad, scripts y Docker

**Proyecto:** Sistemas Operativos – Grupo 09  
**Integrante:** Jaider Stiven Valencia Orobio  
**Código del grupo:** YD09-WFJG  
**Universidad:** Universidad del Valle – sede Yumbo  
**Periodo:** 2026-2

## Introducción

En este sprint se realizaron diferentes actividades relacionadas con la administración y seguridad de sistemas Linux. Se configuraron usuarios y permisos, se activó el firewall, se estableció una conexión SSH mediante llaves, se desarrollaron scripts en Bash, se administraron procesos y se instaló Docker Engine en Ubuntu Server.

A continuación, se presentan los procedimientos realizados y las evidencias de cada uno de los ocho puntos.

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

![Evidencia 1](<consola/Evidencia 1 – Creación del grupo y permisos de carpeta.png>)

![Evidencia 2](<consola/Evidencia 2 - Acceso permitido y denegado.png>)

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

![Usuarios y sudo](consola/Punto2_Captura1_Usuarios_Sudo.png)

![Chmod y chown](consola/Punto2_Captura2_Chmod_Chown.png)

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

![Firewall activo](consola/Punto3_Captura1_Firewall_Activo.png)

![Puerto 8080 bloqueado](consola/Punto3_Captura2_Puerto8080_Bloqueado.png)

![Puerto 8080 permitido](consola/Punto3_Captura3_Puerto8080_Permitido.png)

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

![Conexión SSH sin contraseña](consola/Punto4_Captura1_SSH_Sin_Contrasena.png)

![Kernel actualizado](consola/Punto4_Captura2_Kernel_Actualizado.png)

## 5. Script gráfico

En Manjaro se desarrolló un script en Bash llamado `gestionar_archivos.sh`, diseñado para gestionar archivos mediante un menú de opciones.

El programa permite mostrar los archivos de una carpeta, crear un archivo y consultar la fecha y hora del sistema. Para su desarrollo se utilizaron funciones, condicionales `if`, ciclos y comentarios.

También se creó un lanzador con extensión `.desktop` y un ícono para ejecutar el programa desde el menú de aplicaciones.

**Archivo:** `gestionar_archivos.sh`

**Evidencias:**

![Código del script gráfico](consola/Punto5_Captura1_Codigo_Bash.png)

![Ejecución del programa gráfico](consola/Punto5_Captura2_Programa_Grafico.png)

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

![Código del script de respaldo](consola/Punto6_Captura1_Codigo_Respaldo.png)

![Respaldo funcionando](consola/Punto6_Captura2_Respaldo_Funcionando.png)

![Validación de errores](consola/Punto6_Captura3_Validacion_Error.png)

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

![Árbol de procesos](consola/Punto7_Captura1_Arbol_Procesos.png)

![Consulta de procesos con pgrep](consola/Punto7_Captura2_Pgrep.png)

![Procesos con top](consola/Punto7_Captura3_Top.png)

![Estado S](consola/Punto7_Captura4_Estado_S.png)

![Estado T](consola/Punto7_Captura5_Estado_T.png)

![Estado R](consola/Punto7_Captura6_Estado_R.png)

![Estado Z](consola/Punto7_Captura7_Estado_Z.png)

![Prioridades nice y renice](consola/Punto7_Captura8_Nice_Renice.png)

![Información del directorio proc](consola/Punto7_Captura9_Informacion_Proc.png)

## 8. Docker Engine

Se instaló Docker Engine en Ubuntu Server utilizando el repositorio oficial de Docker. Se habilitó el servicio para que iniciara automáticamente y se agregó el usuario `jaider` al grupo `docker`.

Después de actualizar la sesión, se comprobó que era posible ejecutar comandos Docker sin utilizar `sudo`. También se descargó y ejecutó la imagen de prueba `hello-world`, verificando que la instalación funcionara correctamente.

Finalmente, se consultó la versión del cliente y del servidor, el directorio raíz de almacenamiento de Docker y el espacio disponible en el sistema de archivos.

**Comandos utilizados:**

```bash
sudo systemctl enable --now docker
sudo systemctl status docker
sudo usermod -aG docker jaider
newgrp docker
docker ps
docker run hello-world
docker version
docker info | grep "Docker Root Dir"
df -h /var/lib/docker
```

El directorio raíz de almacenamiento comprobado fue `/var/lib/docker`. Se debe tener en cuenta que pertenecer al grupo `docker` otorga privilegios equivalentes a los de administrador del sistema.

**Evidencias:**

![Servicio Docker activo](consola/Punto8_Captura1_Docker_Activo.png)

![Docker ejecutado sin sudo](consola/Punto8_Captura2_Docker_Sin_Sudo.png)

![Prueba hello-world](consola/Punto8_Captura3_Hello_World.png)

![Versión de Docker](consola/Punto8_Captura4_Version_Docker.png)

![Almacenamiento de Docker](consola/Punto8_Captura5_Almacenamiento.png)

## Conclusión

Con el desarrollo de este sprint se logró fortalecer el manejo de sistemas Linux mediante la configuración de usuarios, grupos, permisos y firewall. También se desarrollaron scripts en Bash para realizar tareas útiles, se practicó la administración de procesos y se instaló Docker Engine.

Las diferentes pruebas permitieron comprobar el funcionamiento de las configuraciones y servicios implementados, dejando las evidencias correspondientes para documentar el trabajo realizado.
