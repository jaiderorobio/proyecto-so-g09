#!/bin/bash

# Script para gestionar archivos del proyecto

CARPETA="$HOME/sprint2"

mostrar_menu() {
    clear
    echo "================================"
    echo "     GESTOR DE ARCHIVOS"
    echo "================================"
    echo "1. Mostrar archivos"
    echo "2. Crear archivo"
    echo "3. Consultar fecha y hora"
    echo "4. Salir"
    echo "================================"
}

while true; do
    mostrar_menu
    read -p "Selecciona una opcion: " opcion

    if [ "$opcion" -eq 1 ]; then
        echo "Archivos disponibles:"
        ls -lh "$CARPETA"

    elif [ "$opcion" -eq 2 ]; then
        read -p "Nombre del archivo: " nombre
        if [ -n "$nombre" ]; then
            touch "$CARPETA/$nombre"
            echo "Archivo creado correctamente."
        else
            echo "Debes escribir un nombre."
        fi

    elif [ "$opcion" -eq 3 ]; then
        date

    elif [ "$opcion" -eq 4 ]; then
        echo "Saliendo del gestor."
        break

    else
        echo "Opcion no valida."
    fi

    read -p "Presiona Enter para continuar..."
done
