#Ejercicio 1

#Variables
registro_crudo  <-  "   pnn  seRRania de la mACaRena   "
texto_sin_espacios  <- tolower(trimws(registro_crudo))
texto_titulo  <- tools::toTitleCase(texto_sin_espacios)
registro_oficial  <- gsub("Pnn", "PNN", texto_titulo)
lenregistro_oficial <- nchar(registro_oficial)

cat(sprintf("El área protegida limpia es: %s y su nombre tiene %d caracteres", registro_oficial, lenregistro_oficial))

#Ejercicio 2
mensaje_sensor <- "ALERTA_SISMICA:1.221,-77.359:PROFUNDIDAD_5KM"
bloque_coords <- unlist(strsplit(mensaje_sensor, ":"))[2]
latitud <-unlist(strsplit(bloque_coords, ","))[1]
longitud <-unlist(strsplit(bloque_coords, ","))[2]
lat <- as.numeric(latitud)
lon <- as.numeric(longitud)

cat(lat, lon)

punto_wkt <- sprintf("POINT(%.4f %.4f)", lon, lat)
print(punto_wkt)

area <- 1250000
area_format <- format(area, big.mark=",")

cat(sprintf("Las coordenadas en el formato WKT es de %s, cuya area afectada fue de %s \n", punto_wkt, area_format))
