import serial
import time
import sys

# --- CONFIGURACIÓN DEL PUERTO SERIAL ---
# Docker necesita que el puerto sea pasado como argumento o definido aquí.
# Usamos un valor predeterminado si no se pasa.
#PORT = sys.argv[1] if len(sys.argv) > 1 else '/dev/ttyUSB0' 
PORT = sys.argv[1]
BAUD_RATE = 19200

# Datos a enviar (ejemplo de argumentos simplificado)
# En una versión real, podrías leer A, B, y OPCODE desde la consola o argumentos.
#    'ADD': 0x20, 32
#    'SUB': 0x22, 34
#    'AND': 0x24, 36
#    'OR':  0x25, 37
#    'XOR': 0x26, 38
#    'NOR': 0x27, 39
#    'SRA': 0x03, 3
#    'SRL': 0x02, 2
#OPCODE = 0x20
#DATA_A = 0x01
#DATA_B = 0x02

try:
    ser = serial.Serial(PORT, BAUD_RATE, timeout=1)
    time.sleep(2)
    print(f"Conectado a {PORT} a {BAUD_RATE} baudios.")

    # --- ENVÍO DE DATOS AL FPGA ---
    #print(f"\nEnviando datos: A={DATA_A}, B={DATA_B}, Opcode={OPCODE}")
    #ser.write(DATA_A.to_bytes(1, 'big'))
    #ser.write(DATA_B.to_bytes(1, 'big'))
    #ser.write(OPCODE.to_bytes(1, 'big'))
    opcode = int(input("Ingrese el opcode (0-255):"))
    dataA = int(input("Ingrese el dato A (0-255):"))
    dataB = int(input("Ingrese el dato B (0-255):"))
    

    data_sended = bytes([opcode, dataA, dataB])
    ser.write(data_sended)
    #ser.write(int(input("Ingrese el dato A (0-255):")).to_bytes(1, 'big'))
    #ser.write(int(input("Ingrese el dato B (0-255):")).to_bytes(1, 'big'))
    #ser.write(int(input("Ingrese el OPCODE (0-255):")).to_bytes(1, 'big'))

    # --- RECEPCIÓN DEL RESULTADO ---
    print("Esperando resultado de la ALU...")
    result_byte = ser.read(1) 
    
    if result_byte:
        result_int = int.from_bytes(result_byte, 'big')
        print(f"\n✅ Resultado de la ALU (decimal): {result_int}")
    else:
        print("Error: No se recibió respuesta del FPGA.")
        
except serial.SerialException as e:
    print(f"Error al abrir o usar el puerto serial: {e}")
    
finally:
    if 'ser' in locals() and ser.is_open:
        ser.close()
        print("Conexión serial cerrada.")