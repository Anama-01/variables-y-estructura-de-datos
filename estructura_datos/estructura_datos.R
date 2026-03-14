#Estructura de datos

##Ejericio 1: Rutas de monitoreo (tuplas y listas)

#Variables
punto_1 <- c(11.1198, -74.0321)
punto_2 <- c(11.1250, -74.0280)
punto_3 <- c(11.1302, -74.0215)

#Colección secuencial

ruta_avistamiento <- list(punto_1, punto_2, punto_3)

#Nuevo punto
#ruta_avistamiento[[4]] <- c(11.1355, -74.0150)
ruta_avistamiento <- c(ruta_avistamiento, list(c(11.1355, -74.0150)))
ruta_avistamiento

#Ultimo reporte ruta
ultimo_reporte <- ruta_avistamiento[[length(ruta_avistamiento)]]
ultimo_reporte

#Nueva lista

elevaciones <- c(850.5, 920.0, 1050.2, 1180.8)
elevacion_maxima <- max(elevaciones)
elevacion_totalpuntos <- length(elevaciones)

mensaje <- sprintf("La elevación máxima fue de %02.1f metros, en un total de %d puntos registrados",
	elevacion_maxima,
	elevacion_totalpuntos)
print(mensaje)

##Ejercicio 2: Metadatos y ecosistema (diccionarios y conjuntos)

#Creación de un diccionario para almacenar metadatos del Parque Nacional Natural Tayrona

pnn_tayrona <- list(
	nombre = "PNN Tayrona",
    area_hectareas = 15000,
    abierto_turismo = TRUE,
    ecosistemas = c("Manglar", "Bosque Seco", "Coral")
)

#Busqueda de clave no existente
fecha_creacion <- if(is.null(pnn_tayrona$fecha_creacion)) "Dato no disponible" else pnn_tayrona$fecha_creacion
cat(sprintf("Fecha de creación del parque: %s", fecha_creacion, "\n"))

#Añadir nueva clave-valor
pnn_tayrona$departamento <- "Magdalena"
pnn_tayrona

#Duplicados
observaciones_crudas <- c("Manglar", "Coral", "Bosque Seco", "Manglar", "Coral", "Matorral")
observaciones_limpias <- unique(observaciones_crudas)

#Operaciones con conjuntos
interseccion_conjuntos <- intersect(observaciones_limpias, pnn_tayrona$ecosistemas)
interseccion_conjuntos

cat("Intersección de ecosistemas avistados hoy:", paste(interseccion_conjuntos, collapse = ", "), "\n")
