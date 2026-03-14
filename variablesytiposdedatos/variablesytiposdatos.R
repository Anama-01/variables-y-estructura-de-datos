## Ejercicio 1: Asignación de variables y operaciones básicas

# Definición de variables

nombre_estacion <- "Páramo de Santurbán"
latitud <- 7.2514
longitud <- -72.9069
elevacion_msnm <- 3350
activa <- TRUE

#Estructura de colección

coordenadas <- c(latitud, longitud)

metadatos_estacion <- list(
  "nombre" = nombre_estacion,
  "coordenadas" = coordenadas,
  "elevacion_msnm" = elevacion_msnm,
  "activa" = activa
)

longitud_coordenadas <- metadatos_estacion$coordenadas[2]
longitud_coordenadas

elevacion_msnm <- elevacion_msnm + 12.5

mensaje <- sprintf(
  "La estación %s se encuentra operativa en la longitud %.4f a una altura actualizada de %.1f msnnm.",
  metadatos_estacion$nombre, 
  longitud_coordenadas, 
  elevacion_msnm
)
print(mensaje)

## Ejercicio 2: Trabajando con strings

registro_crudo <- "   sAnTuaRio de fAuna Y flora iGuaQue   "
registro_limpio <- tolower(trimws(registro_crudo))
registro_limpiotittle <- tools::toTitleCase(registro_limpio)
registro_limpioreplace <- gsub("Y", "y", registro_limpiotittle)

resultado <- sprintf(
  "Reporte de Limpieza Toponímica: \n\t Registro Original: '%s'\n\t Registro Limpio: '%s'\nEstado: Listo para cruce espacial",
  registro_crudo, 
  registro_limpioreplace
)
cat(resultado)