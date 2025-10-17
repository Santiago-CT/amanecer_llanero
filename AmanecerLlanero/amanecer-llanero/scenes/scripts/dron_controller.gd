# Pégalo en el script del nodo DronPlayer (CharacterBody3D)
extends CharacterBody3D

@export var velocidad: float = 5.0
@export var sensibilidad_raton: float = 0.002 # Radianes por píxel

@onready var camara: Camera3D = $DronCamera # Referencia a la cámara hija

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent):
	if event is InputEventMouseMotion:
		# Rotamos todo el cuerpo horizontalmente.
		rotate_y(-event.relative.x * sensibilidad_raton)
		# Rotamos solo la cámara verticalmente.
		camara.rotate_x(-event.relative.y * sensibilidad_raton)
		camara.rotation.x = clamp(camara.rotation.x, -deg_to_rad(89), deg_to_rad(89))

func _physics_process(delta: float):
	var direccion_input = Input.get_vector("izquierda", "derecha", "adelante", "atras")
	var direccion_movimiento = (transform.basis * Vector3(direccion_input.x, 0, direccion_input.y)).normalized()

	if Input.is_action_pressed("arriba"):
		direccion_movimiento.y += 1.0
	if Input.is_action_pressed("abajo"):
		direccion_movimiento.y -= 1.0
		
	velocity = direccion_movimiento * velocidad
	move_and_slide()
