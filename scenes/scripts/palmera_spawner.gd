extends Node3D

"res://scenes/palmera.tscn"
@export var palmera_plantilla: PackedScene

@export var cantidad: int = 10
@export var radio_distribucion: float = 50.0

func _ready():
	if not palmera_plantilla:
		print("Error")
		return
		
	for i in range(cantidad):
		var nueva_palmera = palmera_plantilla.instantiate()
		var posicion_2d = Vector2.from_angle(randf_range(0,TAU)) * randf_range(0,radio_distribucion)
		var posicion_3d = Vector3(posicion_2d.x, 0, posicion_2d.y)
		nueva_palmera.position = posicion_3d
		nueva_palmera.rotation.y = randf_range(0, TAU)
		var escala_aleatoria = randf_range(0.3, 0.6)
		nueva_palmera.scale = Vector3.ONE * escala_aleatoria
		add_child(nueva_palmera)
		
	
