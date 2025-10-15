#!/bin/bash

# --- CONFIGURACIÓN ---
IMAGE_NAME="uart-sender"

# --- LISTA DE PUERTOS DISPONIBLES ---
python3 lsports.py

# --- SELECCIONE EL PUERTO ---
read -p "Ingrese el nombre del puerto serial: " SERIAL_DEVICE

if [ -z "$SERIAL_DEVICE" ]; then
    echo "Error: no ingreso ningun puerto. Finalizando."
    exit 1
fi

# --- LIMPIEZA ---
echo "⚙️  Verificando imágenes existentes..."

IMAGE_ID=$(docker images -q $IMAGE_NAME) #Devuelve el ID de la imagen si la encuentra

if [ -n "$IMAGE_ID" ]; then
    # Si IMAGE_ID no está vacío (-n), la imagen existe.
    echo "Imagen '$IMAGE_NAME' encontrada (ID: $IMAGE_ID). Eliminándola para reconstruir..."
    docker rmi -f $IMAGE_ID
else
    echo "Imagen '$IMAGE_NAME' no encontrada. Procediendo a la construcción."
fi

# --- CONSTRUIR LA IMAGEN ---
echo "Construyendo la imagen Docker '$IMAGE_NAME'..."
docker build -t $IMAGE_NAME .

if [ $? -ne 0 ]; then
    echo "Error al construir la imagen Docker. Terminando."
    docker rmi -f $IMAGE_NAME
    exit 1
fi

# --- 3. EJECUTAR EL CONTENEDOR ---
echo "Ejecutando el contenedor y mapeando el dispositivo serial $SERIAL_DEVICE..."

docker run --rm \
           --device=$SERIAL_DEVICE:$SERIAL_DEVICE \
           $IMAGE_NAME \
           $SERIAL_DEVICE