extends Node3D

@onready var area_deteccion = $Area3D
@onready var reproductor_audio = $AudioStreamPlayer3D

func _ready():

	area_deteccion.input_event.connect(_on_area_3d_input_event)

func _on_area_3d_input_event(camera, event, position, normal, shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
			
			if not reproductor_audio.is_playing():
				print("Vaca tocada, reproduciendo audio descriptivo...")
				reproductor_audio.play()
			# Opcional: Si ya se está reproduciendo, podríamos detenerlo.
			#else:
			#     reproductor_audio.stop()
