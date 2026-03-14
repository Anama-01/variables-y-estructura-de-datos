#Estructura de datos

##Ejericio 1: Rutas de monitoreo (tuplas y listas)

#Variables
punto_1 = (11.1198, -74.0321)
punto_2 =(11.1250, -74.0280)
punto_3= (11.1302, -74.0215)


#Colección secuencial
ruta_avistamiento = [punto_1, punto_2, punto_3]

#Nuevo punto
push!(ruta_avistamiento, (11.1355, -74.0150))

#Ultimo reporte 
ultimo_reporte = ruta_avistamiento[end]

#Nueva lista
elevaciones = [850.5, 920.0, 1050.2, 1180.8]
elevacion_maxima = maximum(elevaciones)
elevacion_totalpuntos = length(elevaciones)

mensaje = "La elevación máxima fue de $elevacion_maxima metros, en un total de $elevacion_totalpuntos puntos registrados"
println(mensaje)

##Ejercicio 2: Metadatos y ecosistema (diccionarios y conjuntos)

#Creación de un diccionario para almacenar metadatos del Parque Nacional Natural Tayrona

pnn_tayrona = Dict(
    "nombre" => "PNN Tayrona",
    "area_hectareas" => 15000,
    "abierto_turismo" => true,
    "ecosistemas" => ["Manglar", "Bosque Seco", "Coral"]
)

#Busqueda de clave no existente
fecha_creacion = get(pnn_tayrona, "fecha_creacion", "Dato no disponible")
println(fecha_creacion)

#Añadir una nueva clave-valor
pnn_tayrona["departamento"] = "Magdalena"
println(pnn_tayrona["departamento"])
println(pnn_tayrona)

#Duplicados
observaciones_crudas = ["Manglar", "Coral", "Bosque Seco", "Manglar", "Coral", "Matorral"]
observaciones_limpias = Set(observaciones_crudas)
println(observaciones_limpias)

#Operaciones con conjuntos
interseccion_conjuntos = intersect(observaciones_limpias,(pnn_tayrona["ecosistemas"]))
println("Intersección de ecosistemas avistados hoy: ", join(interseccion_conjuntos, ", "))