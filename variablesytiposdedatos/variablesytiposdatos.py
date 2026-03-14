## Ejercicio 1: Asignación de variables y operaciones básicas

# Definición de variables

nombre_estacion = "Páramo de Santurbán"
latitud = 7.2514
longitud = -72.9069
elevacion_msnm = 3350
activa = True

#Estructura de colección

coordenadas = (latitud, longitud)

#Diccionario
metadatos_estacion = {
    "nombre": nombre_estacion,
    "coordenadas": coordenadas,
    "elevacion_msnm": elevacion_msnm,
    "activa": activa
}

longitud_coordenadas = metadatos_estacion["coordenadas"][1]

print("La longitud de la estación es:", longitud_coordenadas)

elevacion_msnm += 12.5

print(f"La estación {metadatos_estacion['nombre']} se encuentra operativa en la longitud {metadatos_estacion['coordenadas'][1]} a una altura actualizada de {elevacion_msnm} msnm.")

## Ejercicio 2: Trabajando con strings

registro_crudo = "   sAnTuaRio de fAuna Y flora iGuaQue   "

registro_limpio = registro_crudo.strip().lower().title()
registro_limpioreplace = registro_limpio.replace("Y", "y")

print("Reporte de Limpieza Toponímica: \n\tRegistro Original: '", registro_crudo, "'\n\t Registro Limpio: '",registro_limpioreplace,"'\nEstado: Listo para cruce espacial"
)
