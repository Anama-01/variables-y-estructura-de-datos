#Ejercicio 1

#Variables
registro_crudo = "   pnn  seRRania de la mACaRena   "
texto_sin_espacios = lowercase(strip(registro_crudo))
texto_titulo = titlecase(texto_sin_espacios)
registro_oficial = replace(texto_titulo, "Pnn" => "PNN")
lenregistro_oficial = length(registro_oficial)

println("El área protegida limpia es: $registro_oficial y su nombre tiene $lenregistro_oficial caracteres")

#Ejercicio 2

#Paquetes Julia
using Printf

mensaje_sensor = "ALERTA_SISMICA:1.221,-77.359:PROFUNDIDAD_5KM"
bloque_coords = split(mensaje_sensor, ":")[2]
lat, lon = split(bloque_coords, ",")
latitud = parse(Float64, lat)
longitud = parse(Float64, lon)
println(latitud, ",", longitud)

#Otra manera de aplicar de pasar de String a Float
latitude, longitude = parse.(Float64, [lat, lon])
println(latitude, ",", longitude)

punto_wkt = @sprintf("POINT(%.4f %.4f)", longitud, latitud)

println(punto_wkt)

area= 1250000
area_format = replace(string(area), r"(?<=\d)(?=(\d{3})+(?!\d))" => ",")

println("Las coordenadas en el formato WKT es de $punto_wkt, cuya area afectada fue de $area_format.")