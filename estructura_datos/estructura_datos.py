#Estructura de datos

##Ejericio 1: Rutas de monitoreo (tuplas y listas)

#Variables
punto_1 = (11.1198, -74.0321)
punto_2 =(11.1250, -74.0280)
punto_3= (11.1302, -74.0215)

#Colección secuencial

ruta_avistamiento = [punto_1, punto_2, punto_3]

#Nuevo punto
ruta_avistamiento.append((11.1355, -74.0150))

print(ruta_avistamiento)

#Ultimo reporte con indexación negativa
ultimo_reporte = ruta_avistamiento[-1]

#Nueva lista

elevaciones = [850.5, 920.0, 1050.2, 1180.8]

elevacion_maxima = max(elevaciones)
elevacion_totalpuntos = len(elevaciones)

print(f"La elevación máxima fue de {elevacion_maxima} metros, en un total de {elevacion_totalpuntos} puntos registrados.")


##Ejercicio 2: Metadatos y ecosistema (diccionarios y conjuntos)

#Creación de un diccionario para almacenar metadatos del Parque Nacional Natural Tayrona
pnn_tayrona = {"nombre": "PNN Tayrona",
               "area_hectareas": 15000,
               "abierto_turismo": True,
               "ecosistemas": ["Manglar", "Bosque Seco", "Coral"]
               }

#Busqueda de clave no existente
fecha_creacion = pnn_tayrona.get("fecha_creacion", "Dato no disponible")
print(fecha_creacion)

#Añadir una nueva clave-valor
pnn_tayrona["departamento"] = "Magdalena"
print(pnn_tayrona)

#Duplicados
observaciones_crudas = ["Manglar", "Coral", "Bosque Seco", "Manglar", "Coral", "Matorral"]
observaciones_limpias = set(observaciones_crudas)
print(observaciones_limpias)

#Operaciones con conjuntos
interseccion_conjuntos = observaciones_limpias.intersection(set(pnn_tayrona["ecosistemas"]))
print(f"Intersección de ecosistemas avistados hoy: {', '.join(interseccion_conjuntos)}")