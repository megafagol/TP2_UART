# Usa una imagen base de Python ligera
FROM python:latest

# Establece el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copia los archivos de requerimientos e instala pyserial
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copia el script de Python al contenedor
COPY serial_sender.py .

# Define el comando por defecto para ejecutar el script
CMD ["sudo","python", "serial_sender.py"]