## Ejercicio 1: Asignación de variables y operaciones básicas

# Definición de variables

nombre_estacion = "Páramo de Santurbán"
latitud = 7.2514
longitud = -72.9069
elevacion_msnm = 3350
activa = true

#Estructura de colección

coordenadas = [latitud, longitud]

#Diccionario

metadatos_estacion = Dict(
    "nombre" => nombre_estacion,
    "coordenadas" => coordenadas,
    "elevacion_msnm" => elevacion_msnm,
    "activa" => activa
)

longitud_coordenadas = metadatos_estacion["coordenadas"][2]

println("La longitud de las coordenadas es: ", longitud_coordenadas)

elevacion_msnm += 12.5

mensaje = "La estación $nombre_estacion se encuentra operativa en la longitud $longitud_coordenadas a una altura actualizada de $elevacion_msnm msnm."

println(mensaje)

## Ejercicio 2: Trabajando con strings

registro_crudo = "   sAnTuaRio de fAuna Y flora iGuaQue   "

registro_limpio = strip(titlecase(lowercase(registro_crudo)))
registro_limpioreplace = replace(registro_limpio, "Y" => "y")

resultado = "Reporte de Limpieza Toponímica: \n\tRegistro Original:  $registro_crudo \n\t Registro Limpio: $registro_limpioreplace \n\tEstado: Listo para cruce espacial"
println(resultado)