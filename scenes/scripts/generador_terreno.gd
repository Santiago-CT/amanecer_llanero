# scripts/generador_terreno.gd
extends Node3D

## Arrastra aquí todas tus piezas de terreno (.tscn).
"res://scenes/tierra_modulo.tscn"
@export var modulos_terreno: Array[PackedScene]

## Cuántas piezas quieres a lo ancho (eje X).
@export var ancho_grid: int = 20
## Cuántas piezas quieres a lo largo (eje Z).
@export var largo_grid: int = 20

## ¡Importante! Mide el tamaño de tus módulos y ponlo aquí.
## Por ejemplo, si tu pieza mide 10 metros de ancho, pon 10.
@export var tamano_modulo: float = 10.0


func _ready():
	# Revisamos si tenemos módulos para construir.
	if modulos_terreno.is_empty():
		print("Error: No hay módulos de terreno asignados al generador.")
		return

	# Doble bucle para recorrer la parrilla (grid) en X y Z.
	for x in range(ancho_grid):
		for z in range(largo_grid):
			# 1. Elegimos una pieza al azar de nuestra lista de módulos.
			var modulo_elegido = modulos_terreno.pick_random()
			
			# 2. Creamos una instancia (un clon) de esa pieza.
			var nueva_pieza = modulo_elegido.instantiate()
			
			# 3. Calculamos su posición en el mundo.
			var posicion = Vector3(x * tamano_modulo, 0, z * tamano_modulo)
			nueva_pieza.position = posicion
			
			# 4. (Opcional) Le damos una rotación aleatoria para que no se vea repetitivo.
			nueva_pieza.rotation.y = [0, PI/2, PI, 3*PI/2].pick_random()
			
			# 5. Añadimos la nueva pieza a la escena como hija de este nodo.
			add_child(nueva_pieza)
