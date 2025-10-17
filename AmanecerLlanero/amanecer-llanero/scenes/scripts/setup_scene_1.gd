# scripts/setup_scene_1.gd
extends SceneTree

func _init():
	print("🛠️ Creando estructura de proyecto Amanecer Llanero...")

	# (El código de creación de carpetas no cambia)
	var folders = [
		"res://assets", "res://assets/models", "res://assets/models/animales",
		"res://assets/models/entorno", "res://assets/textures", "res://assets/textures/cielo",
		"res://assets/textures/terreno", "res://assets/audio", "res://scenes",
		"res://scenes/templates", "res://scripts"
	]

	for folder in folders:
		if not DirAccess.dir_exists_absolute(folder):
			DirAccess.make_dir_recursive_absolute(folder)
			print("📁 Carpeta creada: " + folder)


	print("\n🎬 Creando escena principal: Amanecer Llanero...")

	# Crear nodo raíz
	var root = Node3D.new()
	root.name = "Escena1_AmanecerLlanero"

	# World Environment
	var env = WorldEnvironment.new()
	env.name = "WorldEnvironment"
	env.environment = Environment.new()
	root.add_child(env)

	# Luz principal (Sol)
	var sun = DirectionalLight3D.new()
	sun.name = "DirectionalLight3D"
	sun.light_energy = 1.5
	sun.rotation_degrees = Vector3(-45, 30, 0)
	root.add_child(sun)

	# Terreno
	var terreno = MeshInstance3D.new()
	terreno.name = "Terreno"
	terreno.mesh = PlaneMesh.new()
	terreno.scale = Vector3(10, 1, 10)
	root.add_child(terreno)

	# Cámara principal
	var camera = Camera3D.new()
	camera.name = "Camera3D"
	camera.transform = Transform3D(Basis(), Vector3(0, 2, 6)).looking_at(Vector3(0, 0, 0))
	root.add_child(camera)
	
	# Guardar la escena
	var scene_path = "res://scenes/escena_1_amanecer.tscn"
	var packed_scene = PackedScene.new()
	packed_scene.pack(root)
	var error = ResourceSaver.save(packed_scene, scene_path)
	if error == OK:
		print("✅ Escena creada en: " + scene_path)
	else:
		print("❌ Error al guardar la escena.")

	# Crear scripts base
	_create_script("res://scripts/animal.gd", _animal_script_content())
	_create_script("res://scripts/environment_setup.gd", _environment_script_content())
	
	print("\n🌄 Proyecto Amanecer Llanero configurado con éxito.")
	quit()


# --- Funciones auxiliares ---
# CORREGIDO: Se rellenaron las funciones que estaban vacías.

func _create_script(path: String, content: String):
	if not FileAccess.file_exists(path):
		var f: FileAccess = FileAccess.open(path, FileAccess.WRITE)
		f.store_string(content)
		print("📜 Script creado: " + path)

func _animal_script_content() -> String:
	return """# scripts/animal.gd
extends CharacterBody3D

@export var velocidad = 1.0

func _physics_process(delta):
    # Ejemplo de movimiento simple
    var direction = Vector3.FORWARD.rotated(Vector3.UP, rotation.y)
    velocity = direction * velocidad
    move_and_slide()
"""

func _environment_script_content() -> String:
	return """# scripts/environment_setup.gd
extends Node3D

func _ready():
	print("🌳 Entorno listo.")
"""
