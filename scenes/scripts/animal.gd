extends Node3D

@export var nombre: String = "Animal"
@export var velocidad: float = 1.0

func _ready():
	print(nombre, "ha sido cargado en la escena.")
