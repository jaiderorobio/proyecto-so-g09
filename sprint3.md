# Sprint 3 · Cierre

**Estudiante:** Jaider Stiven Valencia Orobio  
**Grupo:** 09  
**Código de identificación:** YD09-L8CC  
**Periodo:** 2026-2  
**Universidad:** Universidad del Valle - Sede Yumbo

[Volver al inicio](index.md)

---

## Introducción

En este sprint se trabajó con Docker y Kubernetes para construir una imagen personalizada basada en Fedora, crear y administrar contenedores, publicar la imagen en Docker Hub y realizar un despliegue utilizando Minikube. También se realizaron pruebas para comprobar el funcionamiento de los contenedores, la administración de réplicas y la recuperación automática de los Pods. Finalmente, se organizaron los archivos y las evidencias en el repositorio del proyecto.

## 1. Dockerfile

Se creó un Dockerfile utilizando Fedora 45 como imagen base. Se instalaron herramientas de desarrollo como Git, Curl, Nano, GCC, GCC-C++ y Make. También se creó un usuario llamado `estudiante` para ejecutar el contenedor sin utilizar directamente el usuario administrador.

El archivo se encuentra en el repositorio en la ruta `sprint3/Dockerfile`.

**Contenido del Dockerfile:**

```dockerfile
# Imagen base Fedora
FROM fedora:45

# Actualizar el sistema e instalar herramientas
RUN dnf -y update && dnf -y install \
    git curl nano gcc gcc-c++ make \
    && dnf clean all

# Crear un usuario normal sin permisos de administrador
RUN useradd -m estudiante

# Ejecutar como usuario normal
USER estudiante

# Establecer la carpeta de trabajo
WORKDIR /home/estudiante

# Abrir una terminal al iniciar el contenedor
CMD ["sh"]
```

**Comandos utilizados:**

```bash
docker build -t jsvalencia12/yd09-l8cc-fedora:1.0 sprint3/
docker images
```

**Evidencias:**

![Dockerfile del Sprint 3](consola/sprint3-01-dockerfile.png)

![Construcción de la imagen Fedora](consola/sprint3-docker-build-fedora.png)

## 2. Creación y administración del contenedor

Se construyó y ejecutó un contenedor a partir de la imagen personalizada de Fedora. Se verificó que el usuario dentro del contenedor fuera `estudiante` y que Git estuviera instalado correctamente.

También se utilizaron los comandos de Docker para consultar los contenedores, ejecutar instrucciones, revisar los registros, inspeccionar su configuración, detenerlos y eliminarlos.

| Comando | Función |
|---|---|
| `docker run` | Crea e inicia un contenedor. |
| `docker ps -a` | Muestra los contenedores existentes. |
| `docker exec` | Ejecuta comandos dentro de un contenedor. |
| `docker logs` | Consulta los registros del contenedor. |
| `docker stop` | Detiene un contenedor. |
| `docker rm` | Elimina un contenedor detenido. |
| `docker inspect` | Muestra la configuración detallada. |

**Comandos utilizados:**

```bash
docker run -it --name fedora-evidencia jsvalencia12/yd09-l8cc-fedora:1.0
docker ps -a
docker exec fedora-evidencia whoami
docker logs fedora-evidencia
docker inspect fedora-evidencia
docker stop fedora-evidencia
docker rm fedora-evidencia
```

Dentro del contenedor también se comprobó Git:

```bash
whoami
git --version
```

**Evidencias:**

![Ejecución del contenedor Fedora](consola/sprint3-docker-run-fedora.png)

![Comprobación de Git en Fedora](consola/sprint3-docker-fedora-git.png)

![Ejecución de comandos dentro del contenedor](consola/sprint3-docker-exec-fedora.png)

![Inspección del contenedor](consola/sprint3-docker-inspect-fedora.png)

![Registros del contenedor](consola/sprint3-docker-logs-fedora.png)

![Detención del contenedor](consola/sprint3-docker-stop-fedora.png)

## 3. Docker Hub

Se publicó la imagen personalizada en Docker Hub con el nombre `jsvalencia12/yd09-l8cc-fedora` y la etiqueta `1.0`.

Después de publicarla, se eliminó la copia local para realizar nuevamente la descarga desde Docker Hub y comprobar que la imagen estuviera disponible públicamente.

**Imagen publicada:**

`jsvalencia12/yd09-l8cc-fedora:1.0`

**Comandos utilizados:**

```bash
docker push jsvalencia12/yd09-l8cc-fedora:1.0
docker rmi jsvalencia12/yd09-l8cc-fedora:1.0
docker pull jsvalencia12/yd09-l8cc-fedora:1.0
```

**Repositorio público de Docker Hub:**

[Consultar imagen Fedora en Docker Hub](https://hub.docker.com/r/jsvalencia12/yd09-l8cc-fedora)

El README de Docker Hub contiene la información de la imagen, la distribución base, las herramientas instaladas y el comando para descargarla.

**Evidencias:**

![Imagen local de Docker](consola/sprint3-docker-imagen-local.png)

![Publicación de la imagen en Docker Hub](consola/sprint3-docker-push-fedora.png)

![Descarga de la imagen desde Docker Hub](consola/sprint3-docker-pull-fedora.png)

## 4. Kubernetes

Se utilizó Minikube en la máquina virtual Ubuntu Server para trabajar con Kubernetes. Se inició el entorno con el controlador Docker y se comprobó el funcionamiento del clúster.

Se creó un Deployment utilizando la imagen personalizada publicada en Docker Hub. Inicialmente se trabajó con dos réplicas y después se aumentó a cuatro.

En el archivo YAML se configuró el comando `sleep infinity` para mantener los contenedores activos, ya que la imagen Fedora no ejecuta un servicio permanente al iniciar.

**Archivo:** `sprint3/kubernetes.yaml`

**Configuración utilizada:**

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: fedora-deployment
spec:
  replicas: 4
  selector:
    matchLabels:
      app: fedora
  template:
    metadata:
      labels:
        app: fedora
    spec:
      containers:
        - name: fedora
          image: jsvalencia12/yd09-l8cc-fedora:1.0
          command: ["sleep", "infinity"]
---
apiVersion: v1
kind: Service
metadata:
  name: fedora
spec:
  type: NodePort
  selector:
    app: fedora
  ports:
    - port: 80
      targetPort: 80
      nodePort: 30279
```

**Comandos utilizados:**

```bash
minikube start --driver=docker --memory=3072 --cpus=2

minikube kubectl -- get nodes

minikube kubectl -- apply -f ~/sprint3/kubernetes.yaml

minikube kubectl -- get pods -o wide

minikube kubectl -- get deployments

minikube kubectl -- get services

minikube kubectl -- scale deployment fedora-deployment --replicas=4

minikube kubectl -- get pods
```

Para verificar el funcionamiento de las herramientas dentro de los Pods se ejecutaron:

```bash
minikube kubectl -- exec NOMBRE_DEL_POD -- git --version

minikube kubectl -- exec NOMBRE_DEL_POD -- whoami
```

También se eliminó uno de los Pods para comprobar su recuperación automática:

```bash
minikube kubectl -- delete pod NOMBRE_DEL_POD

minikube kubectl -- get pods
```

**Recuperación automática:**

El Deployment administra las réplicas mediante un ReplicaSet. Cuando se elimina un Pod, el ReplicaSet detecta que falta una réplica y crea otro Pod para mantener la cantidad configurada.

**Evidencias:**

![Configuración del archivo YAML](consola/sprint3-kubernetes-archivo-yaml.png)

![Despliegue inicial de Fedora](consola/sprint3-kubernetes-fedora-2-replicas.png)

![Comprobación de Git y usuario dentro del Pod](consola/sprint3-kubernetes-fedora-git-usuario.png)

![Cuatro réplicas de Fedora](consola/sprint3-kubernetes-fedora-4-replicas.png)

![Servicio de Kubernetes para Fedora](consola/sprint3-kubernetes-fedora-servicio.png)

![Recuperación automática del Pod](consola/sprint3-kubernetes-fedora-recuperacion-pod.png)

## 5. Sitio web del proyecto

Se utilizó GitHub Pages para documentar el desarrollo del proyecto. El sitio contiene la portada, la información de las distribuciones utilizadas, las versiones, la ficha de verificación y las páginas correspondientes a los diferentes sprints.

También se organizó el repositorio para mantener los archivos de configuración y las evidencias del trabajo.

**Enlaces del proyecto:**

- [Repositorio público en GitHub](https://github.com/jaiderorobio/proyecto-so-g09)
- [Sitio web del proyecto](https://jaiderorobio.github.io/proyecto-so-g09/)
- [Archivo Dockerfile](https://github.com/jaiderorobio/proyecto-so-g09/blob/main/sprint3/Dockerfile)
- [Archivo Kubernetes](https://github.com/jaiderorobio/proyecto-so-g09/blob/main/sprint3/kubernetes.yaml)

### Distribuciones y versiones

Para el desarrollo del proyecto se utilizaron las siguientes distribuciones:

| Distribución | Uso en el proyecto |
|---|---|
| Manjaro | Máquina virtual con entorno gráfico. |
| Ubuntu Server 26.04.1 LTS | Máquina virtual de consola. |
| Fedora 45 | Distribución utilizada como imagen base de Docker. |

La información de las versiones y la ficha de verificación se encuentra documentada en el archivo `ficha-version.md`.

### Cuadro comparativo de las distribuciones

| Característica | Manjaro | Ubuntu Server | Fedora |
|---|---|---|---|
| Tipo de sistema | GNU/Linux | GNU/Linux | GNU/Linux |
| Entorno utilizado | Gráfico XFCE | Consola | Imagen de contenedor |
| Gestor de paquetes | Pacman | APT | DNF |
| Instalación de programas | Repositorios de Manjaro | Repositorios de Ubuntu | Repositorios de Fedora |
| Interfaz de trabajo | Escritorio gráfico | Línea de comandos | Línea de comandos en el contenedor |
| Uso en el proyecto | Máquina virtual gráfica | Máquina virtual de consola | Imagen personalizada de Docker |

### Organización de las páginas

El sitio web del proyecto cuenta con las siguientes páginas:

- Portada del proyecto.
- Sprint 0.
- Sprint 1.
- Sprint 2.
- Sprint 3.

### Conclusión del integrante

Durante el desarrollo de este proyecto pude aprender y practicar diferentes conceptos de sistemas operativos, virtualización, Docker y Kubernetes. En este último sprint aprendí a construir una imagen personalizada, publicarla en Docker Hub y utilizarla dentro de un clúster de Kubernetes. También comprendí cómo funcionan las réplicas y la recuperación automática de los Pods. Este trabajo me permitió fortalecer mis conocimientos mediante la práctica y documentar los procedimientos realizados.

### Declaración de uso de inteligencia artificial

Se utilizó inteligencia artificial como apoyo para organizar la documentación, consultar conceptos y orientar algunos procedimientos. Las actividades prácticas, los comandos, las configuraciones y las evidencias corresponden al trabajo desarrollado durante el proyecto.

## Código de identificación del Sprint 3

El código de identificación asignado para este sprint fue `YD09-L8CC`.

Se utilizó el archivo `codigo_sprint3.txt` en las máquinas virtuales para identificar el trabajo realizado, junto con la fecha y la información del usuario.

**Evidencias:**

![Código de identificación del Sprint 3](consola/sprint3-codigo-identificacion.png)

![Código y fecha en la máquina gráfica](grafico/sprint3-codigo-y-fecha-grafica.png)

## Video de sustentación

El video de sustentación debe mostrar el desarrollo del sprint, las actividades realizadas y las evidencias correspondientes, con una duración máxima de cinco minutos y la participación del estudiante.

**Enlace del video:** Pendiente de agregar.

## Archivos del repositorio

Los archivos principales correspondientes al Sprint 3 son:

- `sprint3/Dockerfile`
- `sprint3/kubernetes.yaml`
- `sprint3.md`

## Commits del proyecto

Los archivos Dockerfile y Kubernetes se agregaron al repositorio mediante commits realizados en la rama `main`.

---

**Proyecto de Sistemas Operativos - Grupo 09**  
**Universidad del Valle - Sede Yumbo**
