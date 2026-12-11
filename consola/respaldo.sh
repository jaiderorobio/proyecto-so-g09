
#!/bin/bash

# Script para realizar copias de seguridad del proyecto

ORIGEN="/srv/proyecto"
DESTINO="/tmp/respaldos"
FECHA=$(date +%Y%m%d_%H%M%S)

# Validar argumentos
if [ "$#" -gt 1 ]; then
    echo "Uso: $0 [nombre_del_respaldo]"
    exit 1
fi

# Validar la carpeta de origen
if [ ! -d "$ORIGEN" ]; then
    echo "Error: no existe la carpeta de origen"
    exit 1
fi

# Crear carpeta de respaldos
mkdir -p "$DESTINO"

NOMBRE="${1:-respaldo_$FECHA}"

# Crear copia de seguridad
if tar -czf "$DESTINO/$NOMBRE.tar.gz" --exclude="$DESTINO" -C /srv proyecto; then
    echo "Respaldo creado correctamente:"
    echo "$DESTINO/$NOMBRE.tar.gz"
    exit 0
else
    echo "Error al crear el respaldo"
    exit 1
fi
