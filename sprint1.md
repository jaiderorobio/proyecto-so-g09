<link rel="stylesheet" href="estilos.css">

# Sprint 1 — Instalación y configuración de máquinas virtuales

**Estudiante:** Jaider Stiven Valencia Orobio  
**Grupo:** 09  
**Código:** YD09-6DBT  
**Fecha:** 27 de noviembre de 2026  

[Volver al inicio](index.html) | [Repositorio del proyecto](https://github.com/jaiderorobio/proyecto-so-g09)

---

## Introducción

En este Sprint 1 instalé dos sistemas operativos en Oracle VirtualBox: Manjaro Linux con entorno gráfico y Ubuntu Server con interfaz de consola.

Durante el trabajo configuré las máquinas virtuales, dividí los discos en particiones, instalé los programas necesarios y preparé la red para que las dos máquinas se pudieran comunicar.

También hice pruebas con ping y SSH para comprobar la conexión y guardé una instantánea de cada máquina.

---

## Punto 1. Instalación de Manjaro Linux

### Características de la máquina

| Característica | Configuración |
|---|---|
| Nombre | g09-grafica |
| Sistema operativo | Manjaro XFCE |
| Memoria RAM | 4096 MB |
| Procesadores | 2 |
| Disco virtual | 35 GB |
| Usuario | jaider |

### Instalación y particiones

Primero creé la máquina virtual en VirtualBox y configuré la memoria RAM, los procesadores y el disco.

Después instalé Manjaro Linux. Durante la instalación dividí manualmente el disco en tres particiones: una para el sistema operativo, otra para swap y otra para mis archivos personales.

![Particiones de Manjaro](grafico/01-manjaro-particiones.png)

### Navegadores instalados

En Manjaro comprobé que funcionaran los dos navegadores solicitados: Firefox y Chromium.

![Navegadores de Manjaro](grafico/09-manjaro-dos-navegadores.png)

### Editores instalados

También instalé y verifiqué los editores Mousepad y Geany.

![Editores de Manjaro](grafico/10-manjaro-dos-editores.png)

### Verificación del usuario, código y fecha

Para comprobar los datos de la máquina utilicé estos comandos:

```bash
whoami
hostname
cat ~/codigo_sprint1.txt
date
```

Con ellos revisé el usuario, el nombre del equipo, el código del grupo y la fecha.

![Código y fecha de Manjaro](grafico/04-manjaro-codigo-fecha.png)

### Verificación de las particiones

Después ejecuté:

```bash
lsblk -f
df -h
cat /etc/fstab
```

Con estos comandos pude revisar cómo habían quedado las particiones del disco.

---

## Punto 2. Instalación de Ubuntu Server

### Características de la máquina

| Característica | Configuración |
|---|---|
| Nombre | g09-consola |
| Sistema operativo | Ubuntu Server 26.04.1 LTS |
| Memoria RAM | 3072 MB |
| Procesadores | 2 |
| Disco virtual | 25 GB |
| Usuario | jaider |

### Instalación y particiones

Para la segunda máquina virtual utilicé Ubuntu Server.

Creé la máquina en VirtualBox, le asigné 3 GB de memoria RAM, dos procesadores y un disco de 25 GB.

Durante la instalación hice las particiones manualmente. En este caso utilicé cuatro: `/`, `swap`, `/home` y `/var`.

![Particiones de Ubuntu](consola/12-ubuntu-particiones.png)

### Herramientas instaladas

Después instalé las herramientas que necesitaba para trabajar desde la terminal.

Utilicé este comando:

```bash
sudo apt install -y make rsync curl git wget
```

Luego comprobé que las herramientas se hubieran instalado.

![Herramientas de Ubuntu](consola/17-ubuntu-herramientas.png.png)

### Verificación del usuario, código y fecha

También creé el archivo con el código del grupo y revisé los datos del sistema.

Los comandos fueron:

```bash
whoami
hostname
cat ~/codigo_sprint1.txt
date
```

El código que verifiqué fue:

```text
YD09-6DBT
```

![Código y fecha de Ubuntu](consola/18-ubuntu-codigo-fecha.png)

### Verificación de particiones

Para revisar las particiones ejecuté:

```bash
lsblk -f
df -h
cat /etc/fstab
```

Así comprobé cómo estaba dividido el disco de Ubuntu Server.

---

## Punto 3. Justificación del tamaño de las particiones

### Particiones de Manjaro

En Manjaro utilicé un disco de 35 GB y lo dividí en tres particiones.

| Partición | Tamaño | Justificación de referencia |
|---|---|---|
| `/` | 20 GB | Dejé este espacio para instalar Manjaro, los navegadores, los editores y los demás archivos del sistema. |
| `swap` | 3 GB | Reservé este espacio para apoyar la memoria RAM cuando el sistema lo necesite. |
| `/home` | 12 GB | Separé este espacio para guardar mis archivos y configuraciones personales. |

Para revisar las particiones utilicé:

```bash
lsblk -f
df -h
cat /etc/fstab
```

![Particiones de Manjaro verificadas](grafico/05-manjaro-particiones-lsblk.png)

### Particiones de Ubuntu Server

En Ubuntu Server utilicé un disco de 25 GB y lo dividí en cuatro particiones.

| Partición | Tamaño aproximado | Justificación de referencia |
|---|---|---|
| `/` | 12 GB | Asigné este espacio para instalar Ubuntu Server y guardar los archivos principales del sistema. |
| `swap` | 2 GB | Dejé este espacio para apoyar la memoria RAM cuando sea necesario. |
| `/home` | 7 GB | Reservé esta parte del disco para los archivos personales del usuario. |
| `/var` | 4 GB | Separé este espacio para los registros y otros archivos que el servidor va generando. |

Para comprobar las particiones ejecuté:

```bash
lsblk -f
df -h
cat /etc/fstab
```

![Particiones de Ubuntu verificadas](consola/14-ubuntu-lsblk.png)

---

## Punto 4. Configuración de red y conexión SSH

### Configuración de los adaptadores

Para que las máquinas pudieran conectarse entre ellas configuré dos adaptadores de red en VirtualBox.

- **Adaptador 1:** NAT, para tener conexión a Internet.
- **Adaptador 2:** Solo-anfitrión, para que Manjaro y Ubuntu se pudieran comunicar.

### Direcciones IP

| Máquina | Interfaz | Dirección IP |
|---|---|---|
| Manjaro | enp0s8 | 192.168.56.10/24 |
| Ubuntu Server | enp0s8 | 192.168.56.20/24 |

### Comprobación de la red

Primero revisé las direcciones IP con:

```bash
ip -br addr
```

Después, desde Manjaro, envié cuatro paquetes a Ubuntu con este comando:

```bash
ping -c 4 192.168.56.20
```

La prueba funcionó: se enviaron cuatro paquetes y se recibieron los cuatro, sin pérdida.

### Conexión por SSH

Cuando comprobé que las máquinas se podían comunicar, hice la conexión SSH desde Manjaro hacia Ubuntu Server.

Utilicé:

```bash
ssh jaider@192.168.56.20
```

Después de ingresar pude utilizar la terminal de Ubuntu desde Manjaro.

Para comprobarlo ejecuté:

```bash
whoami
hostname
cat ~/codigo_sprint1.txt
date
```

También probé la conexión en sentido contrario, desde Ubuntu hacia Manjaro, con:

```bash
ping -c 4 192.168.56.10
```

Esta prueba también funcionó y no hubo pérdida de paquetes.

Con estas pruebas confirmé que las dos máquinas estaban conectadas y que SSH funcionaba.

### Evidencia de la conexión

![Conexión SSH y ping](grafico/30-ssh-solo-anfitrion.png)

---

## Punto 5. Creación de instantáneas

Cuando terminé la instalación y la configuración inicial, guardé una instantánea de cada máquina virtual.

A las dos instantáneas les puse el mismo nombre:

```text
instalacion-limpia
```

### Instantánea de Manjaro

![Instantánea de Manjaro](grafico/11-manjaro-instantanea.png)

### Instantánea de Ubuntu Server

![Instantánea de Ubuntu](consola/29-ubuntu-instantanea.png)

La idea de crear estas instantáneas es tener un punto al que pueda regresar si más adelante cambio alguna configuración y algo deja de funcionar.

Así puedo recuperar el estado que guardé sin tener que instalar todo nuevamente.

---

## Video de demostración

**Duración:** 6 minutos y 29 segundos.

**Estudiante:** Jaider Stiven Valencia Orobio.

**Enlace:** [Ver video de demostración del Sprint 1](https://youtu.be/X_8JBL4QowY)

En este video muestro las dos máquinas virtuales,
las particiones configuradas, los programas instalados,
las pruebas de conectividad mediante ping y SSH,
y las instantáneas de seguridad creadas en VirtualBox.

### Reproducir video

<iframe
  width="100%"
  height="400"
  src="https://www.youtube.com/embed/X_8JBL4QowY"
  title="Sprint 1 - Sistemas Operativos - Grupo 09"
  frameborder="0"
  allowfullscreen>
</iframe>

En el video mostraré las dos máquinas virtuales, las particiones, los programas instalados, las pruebas de red, la conexión SSH y las instantáneas.

---

## Conclusión personal

**Jaider Stiven Valencia Orobio**

En este primer sprint aprendí a instalar y configurar dos sistemas operativos diferentes en VirtualBox.

Al principio tuve que revisar varias configuraciones, especialmente las particiones y la conexión de red, pero con las pruebas pude comprobar que las máquinas estaban funcionando.

También aprendí a utilizar algunos comandos de Linux para revisar los discos, comprobar las direcciones IP y conectarme por SSH.

Lo que más me ayudó fue hacer las pruebas de conexión entre Manjaro y Ubuntu, porque pude ver cómo se comunican dos máquinas virtuales.

Este trabajo me permitió practicar varios de los temas que hemos visto en la materia de Sistemas Operativos.

---

## Declaración de uso de inteligencia artificial

Para este proyecto utilicé ChatGPT como apoyo cuando tenía dudas sobre algunos comandos de Linux y sobre la configuración de las máquinas virtuales.
las configuraciones y los comandos ejecutados corresponden a las actividades que realicé en VirtualBox.

---

## Evidencias adicionales

- [Todas las capturas de Manjaro](https://github.com/jaiderorobio/proyecto-so-g09/tree/main/grafico)
- [Todas las capturas de Ubuntu Server](https://github.com/jaiderorobio/proyecto-so-g09/tree/main/consola)
- [Repositorio del proyecto](https://github.com/jaiderorobio/proyecto-so-g09)

---

**Universidad del Valle — Sede Yumbo**  
**Programa:** Tecnología en Desarrollo de Software  
**Asignatura:** Sistemas Operativos  
**Grupo:** 09
