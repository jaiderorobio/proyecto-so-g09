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
