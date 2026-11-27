# proyecto de Sistemas Operativos - Grupo 09

## Sprint 1: Instalación y configuración de maquinas virtuales

**Universidad:** Universidad del Valle — Sede Yumbo  
**Programa:** Tecnología en Desarrollo de Software  
**Asignatura:** Sistemas Operativos  
**Estudiante:** Jaider Stiven Valencia Orobio  
**Grupo:** 09  
**Código del grupo:** YD09-6DBT  
**Fecha:** 27 de noviembre de 2026  

---

## 1. Introducción

En este Sprint 1 se instalaron y configuraron dos sistemas operativos utilizando Oracle VirtualBox:

- Manjaro Linux con entorno gráfico XFCE.
- Ubuntu Server con interfaz de consola.

El objetivo fue preparar las máquinas virtuales, configurar sus particiones, instalar herramientas, establecer una red interna y comprobar la comunicación mediante ping y SSH.

## 2. Características de las máquinas virtuales

| Característica | Manjaro | Ubuntu Server |
|---|---|---|
| Nombre de la máquina | g09-grafica | g09-consola |
| Sistema operativo | Manjaro XFCE | Ubuntu Server 26.04.1 LTS |
| Procesadores | 2 | 2 |
| Memoria RAM | 4096 MB | 3072 MB |
| Disco virtual | 35 GB | 25 GB |
| Usuario | jaider | jaider |
| Adaptador 1 | NAT | NAT |
| Adaptador 2 | Red interna | Red interna |
| Nombre de red interna | so-g09 | so-g09 |

## 3. Instalación de Manjaro

Se creó la máquina virtual `g09-grafica` y se instaló Manjaro Linux con entorno XFCE.

Durante la instalación se configuraron las particiones del disco, el usuario y el nombre del equipo.

### Particionado de Manjaro

![Particiones de Manjaro](grafico/01-manjaro-particiones.png)

### Resumen de instalación

![Resumen de Manjaro](grafico/02-manjaro-resumen.png)

### Instalación completada

![Instalación de Manjaro](grafico/03-manjaro-instalacion-completada.png)

### Verificación de usuario, código y fecha

![Código y fecha de Manjaro](grafico/04-manjaro-codigo-fecha.png)

### Verificación de particiones

Se utilizaron los siguientes comandos:

```bash
lsblk -f
df -h
cat /etc/fstab
