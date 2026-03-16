#Ejercicio 1

#Variables
registro_crudo = "   pnn  seRRania de la mACaRena   "
texto_sin_espacios = registro_crudo.lower().strip()
texto_titulo = texto_sin_espacios.title()
registro_oficial = texto_titulo.replace("Pnn", "PNN")

print(f"El área protegida limpia es: {registro_oficial} y su nombre tiene {len(registro_oficial)} caracteres")

#Ejercicio 2
mensaje_sensor = "ALERTA_SISMICA:1.221,-77.359:PROFUNDIDAD_5KM"
bloque_coords = mensaje_sensor.split(":")[1]
latitud, longitud = bloque_coords.split(",")
lat = float(latitud)
long = float(longitud)

print(lat, long)

punto_wkt = f"POINT({long:.4f} {lat:.4f})"
print(punto_wkt)

area= 1250000

print(f"Las coordenadas en el formato WKT es de {punto_wkt}, cuya area afectada fue de {area:,}.")