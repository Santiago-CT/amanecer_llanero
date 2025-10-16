extends Camera3D

@export var velocidad: float = 5.0
@export var sensibilidad_raton: float = 0.002 

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * sensibilidad_raton)

		rotate_object_local(Vector3.RIGHT, -event.relative.y * sensibilidad_raton)

		rotation.x = clamp(rotation.x, -deg_to_rad(89), deg_to_rad(89))

func _physics_process(delta: float):
	var direccion_input = Input.get_vector("izquierda", "derecha", "adelante", "atras")
	
	
	var direccion_movimiento = (transform.basis * Vector3(direccion_input.x, 0, direccion_input.y)).normalized()

	if Input.is_action_pressed("arriba"):
		direccion_movimiento.y += 1.0
	if Input.is_action_pressed("abajo"):
		direccion_movimiento.y -= 1.0
		
	global_position += direccion_movimiento * velocidad * delta
	
	global_position.y = max(global_position.y,1)
