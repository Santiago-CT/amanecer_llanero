# Pégalo en el script del nodo raíz de la vaca
extends Node3D

@onready var reproductor_audio: AudioStreamPlayer3D = $AudioStreamPlayer3D

# Esta función se llama cuando un cuerpo FÍSICO entra en el Area3D.
func _on_area_3d_body_entered(body: Node3D):
	# Verificamos si el cuerpo que entró es nuestro jugador.
	if body is CharacterBody3D:
		if not reproductor_audio.is_playing():
			print("Jugador cerca, reproduciendo audio...")
			reproductor_audio.play()

# Esta función se llama cuando un cuerpo FÍSICO sale del Area3D.
func _on_area_3d_body_exited(body: Node3D):
	# Verificamos si el cuerpo que salió es nuestro jugador.
	if body is CharacterBody3D:
		if reproductor_audio.is_playing():
			print("Jugador se alejó, deteniendo audio.")
			reproductor_audio.stop()
