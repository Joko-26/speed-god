extends Node
class_name Shooting

@export var gun_cords: Vector3

@onready var camera: Camera3D = $"../cameraController/Camera3D"
@onready var margin_container: MarginContainer = $"../HUD/MarginContainer"
@onready var player: Player = $".."

var guns: Array[GunRes]
var equiped_gun: int
var curr_gun: Gun

func change_gun(to: int):
	if guns[to] != null:
		# clear previous gun
		for child in camera.get_children():
			child.queue_free()
		
		var new_gun = load(guns[to].gun_scene).new()

		var loaded_new_gun_model = load(guns[to].gun_model)
		var new_gun_model = loaded_new_gun_model.instantiate()
		camera.add_child(new_gun_model)
		new_gun_model.position = guns[to].model_cords

		# set guns runtime vars
		new_gun.camera_controller = camera
		new_gun.player = player
		new_gun.position = gun_cords
		new_gun.gun_stats = guns[to].gun_stats
		new_gun.gun_model = new_gun_model

		camera.add_child(new_gun)
		curr_gun = new_gun

func add_gun(added_gun: GunRes):
	if added_gun.gun_stats.gun_type <= guns.size() - 1:
		guns[added_gun.gun_stats.gun_type] = added_gun
		print("hey")
	else:
		guns.insert(added_gun.gun_stats.gun_type ,added_gun)
		print("hey2")
	print(guns)
	print(added_gun.gun_stats.gun_type)

func _ready() -> void:
	guns.resize(2)
	add_gun(load("res://resources/guns/pistol/pistol_res.tres"))
	add_gun(load("res://resources/guns/rifle/rifle_res.tres"))
	change_gun(0)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("1"):
		change_gun(0)
	elif Input.is_action_just_pressed("2"):
		change_gun(1)
