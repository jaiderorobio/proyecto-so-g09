
<link rel="stylesheet" href="estilos.css">

# Sprint 1 — Instalación y configuración de máquinas virtuales

**Estudiante:** Jaider Stiven Valencia Orobio  
**Grupo:** 09  
**Código:** YD09-6DBT  
**Fecha de entrega inicial:** 27 de noviembre de 2026  
**Actualización de evidencias:** 3 y 4 de diciembre de 2026  

[Volver al inicio](index.html) | [Repositorio del proyecto](https://github.com/jaiderorobio/proyecto-so-g09)

---

## Introducción

En este Sprint 1 instalé dos sistemas operativos en Oracle VirtualBox: Manjaro Linux con entorno gráfico y Ubuntu Server con interfaz de consola.

Durante el trabajo configuré las máquinas virtuales, dividí los discos en particiones, instalé los programas necesarios y preparé la red para que las dos máquinas se pudieran comunicar.

También hice pruebas con ping y SSH para comprobar la conexión y guardé una instantánea de cada máquina.

Después de recibir la retroalimentación del profesor, realicé nuevas comprobaciones para completar las evidencias que faltaban.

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

### Justificación de las particiones

| Partición | Tamaño | Mi justificación |
|---|---|---|
| `/` | 20 GB | Dejé este espacio para instalar Manjaro, los navegadores, los editores y los demás archivos del sistema. |
| `swap` | 3 GB | Reservé este espacio para apoyar la memoria RAM cuando el sistema lo necesite. |
| `/home` | 12 GB | Separé este espacio para guardar mis archivos y configuraciones personales. |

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

### Verificación de particiones — Evidencias corregidas

Para completar las evidencias solicitadas, repetí los comandos mostrando la fecha y el prompt `jaider@g09-grafica`.

#### Comando lsblk -f

```bash
date
lsblk -f
```

Este comando muestra las particiones, los sistemas de archivos y sus puntos de montaje.

En el resultado se pueden observar las particiones correspondientes a `/`, `swap` y `/home`.

![Manjaro - lsblk con fecha](grafico/31-manjaro-lsblk-fecha.png)

#### Comando df -h

```bash
date
df -h
```

Con este comando revisé el espacio total, utilizado y disponible de las particiones.

![Manjaro - df con fecha](grafico/32-manjaro-df-fecha.png)

#### Comando cat /etc/fstab

```bash
date
cat /etc/fstab
```

Este comando permite revisar la configuración de montaje de las particiones del sistema.

![Manjaro - fstab con fecha](grafico/33-manjaro-fstab-fecha.png)

Las tres capturas muestran el usuario, el nombre de la máquina, la fecha y los resultados de los comandos.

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

### Justificación de las particiones

| Partición | Tamaño aproximado | Mi justificación |
|---|---|---|
| `/` | 12 GB | Asigné este espacio para instalar Ubuntu Server y guardar los archivos principales del sistema. |
| `swap` | 2 GB | Dejé este espacio para apoyar la memoria RAM cuando sea necesario. |
| `/home` | 7 GB | Reservé esta parte del disco para los archivos personales del usuario. |
| `/var` | 4 GB | Separé este espacio para los registros y otros archivos que el servidor va generando. |

### Verificación de particiones

Para comprobar cómo quedó dividido el disco ejecuté:

```bash
lsblk -f
df -h
cat /etc/fstab
```

#### Particiones del disco

![Particiones verificadas en Ubuntu](consola/14-ubuntu-lsblk.png)

#### Espacio disponible

![Ubuntu - df h](consola/15-ubuntu-df-h.png)

#### Configuración de montaje

![Ubuntu - fstab](consola/16-ubuntu-fstab.png)

### Instalación de herramientas

Después instalé las herramientas necesarias para trabajar desde la terminal.

Utilicé el comando:

```bash
sudo apt install -y make rsync curl git wget
```

![Instalación de herramientas](consola/17-ubuntu-herramientas.png.png)

### Verificación de las cinco herramientas — Evidencias corregidas

Después de recibir la retroalimentación, comprobé las versiones de las cinco herramientas para demostrar que estaban instaladas.

En cada captura se muestra la fecha, el usuario y el resultado correspondiente.

#### 1. GNU Make

```bash
date
make --version
```

**Versión comprobada:** GNU Make 4.4.1.

![Ubuntu - GNU Make](consola/34-ubuntu-make-version.png)

#### 2. Rsync

```bash
date
rsync --version
```

**Versión comprobada:** rsync 3.4.1.

![Ubuntu - Rsync](consola/35-ubuntu-rsync-version.png)

#### 3. Curl

```bash
date
curl --version
```

**Versión comprobada:** curl 8.18.0.

![Ubuntu - Curl](consola/36-ubuntu-curl-version.png)

#### 4. Git

```bash
date
git --version
```

**Versión comprobada:** Git 2.53.0.

![Ubuntu - Git](consola/37-ubuntu-git-version.png)

#### 5. Wget

```bash
date
wget --version
```

**Versión comprobada:** GNU Wget 1.25.0.

![Ubuntu - Wget](consola/38-ubuntu-wget-version.png)

Con estas pruebas comprobé las cinco herramientas mediante sus comandos de versión.

### Verificación del usuario, código y fecha

También creé el archivo con el código del grupo y revisé los datos del sistema.

```bash
whoami
hostname
cat ~/codigo_sprint1.txt
date
```

El código verificado fue:

```text
YD09-6DBT
```

![Código y fecha de Ubuntu](consola/18-ubuntu-codigo-fecha.png)

---

## Punto 3. Configuración de red

### Configuración de los adaptadores

Para que las máquinas pudieran comunicarse configuré dos adaptadores de red en VirtualBox.

- **Adaptador 1:** NAT, para tener conexión a Internet.
- **Adaptador 2:** Solo-anfitrión, para que Manjaro y Ubuntu se pudieran comunicar.

### Direcciones IP

| Máquina | Interfaz | Dirección IP |
|---|---|---|
| Manjaro | enp0s8 | 192.168.56.10/24 |
| Ubuntu Server | enp0s8 | 192.168.56.20/24 |

### Verificación de la IP de Manjaro

En Manjaro ejecuté:

```bash
date
ip a
```

En la captura aparece la interfaz `enp0s8` con la dirección `192.168.56.10/24`.

![Manjaro - ip a con fecha](grafico/41-manjaro-ip-a-fecha.png)

### Verificación de la IP de Ubuntu

En Ubuntu Server ejecuté:

```bash
date
ip a
```

En el resultado aparece la interfaz `enp0s8` con la dirección `192.168.56.20/24`.

![Ubuntu - ip a con fecha](consola/39-ubuntu-ip-a-fecha.png)

### Prueba de conexión de Manjaro hacia Ubuntu

Desde Manjaro ejecuté:

```bash
date
ping -c 4 192.168.56.20
```

Se enviaron cuatro paquetes y se recibieron los cuatro, sin pérdida.

![Ping de Manjaro hacia Ubuntu](grafico/40-manjaro-ping-ubuntu-fecha.png)

### Prueba de conexión de Ubuntu hacia Manjaro

Desde Ubuntu Server ejecuté:

```bash
date
ping -c 4 192.168.56.10
```

Esta prueba también fue exitosa. Se enviaron cuatro paquetes y se recibieron los cuatro, con 0 % de pérdida.

![Ping de Ubuntu hacia Manjaro](consola/42-ubuntu-ping-manjaro-fecha.png)

Con estas pruebas confirmé que las dos máquinas se pueden comunicar por medio de la red configurada.

---

## Punto 4. Conexión SSH

### Configuración y prueba

Después de comprobar la comunicación por red, realicé una conexión SSH desde Manjaro hacia Ubuntu Server.

Utilicé el comando:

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

Con estos comandos confirmé que estaba conectado a `g09-consola` y que el código del grupo también aparecía dentro de la sesión SSH.

### Evidencia de la conexión SSH

![Conexión SSH entre Manjaro y Ubuntu](grafico/30-ssh-solo-anfitrion.png)

La prueba confirmó que podía acceder a Ubuntu Server de forma remota desde Manjaro.

---

## Punto 5. Creación de instantáneas

Cuando terminé la instalación y la configuración inicial, guardé una instantánea de cada máquina virtual.

A las dos les puse el mismo nombre:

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

**Duración:** 3 minutos y 56 segundos.

**Estudiante:** Jaider Stiven Valencia Orobio.

**Enlace:** [Ver video de demostración del Sprint 1](https://youtu.be/WmiXMkPlB4w)

En este video muestro las dos máquinas virtuales, las particiones configuradas, los programas instalados, las pruebas de conectividad mediante ping y SSH, y las instantáneas creadas en VirtualBox.

### Reproducir video

<iframe
  width="100%"
  height="400"
  src="https://www.youtube.com/embed/WmiXMkPlB4w"
  title="Sprint 1 - Sistemas Operativos - Grupo 09"
  frameborder="0"
  allowfullscreen>
</iframe>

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

Las configuraciones y los comandos ejecutados corresponden a las actividades que realicé en VirtualBox.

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
