# Esta función es la forma más portable de obtener la lista real:
import serial.tools.list_ports

print("\nLISTA DE PUERTOS DISPONIBLES:")
for port in serial.tools.list_ports.comports():
    print(port.device)
