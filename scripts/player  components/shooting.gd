extends Node
class_name Shooting

@export var gun_cords: Vector3

@onready var camera: Camera3D = $"../cameraController/Camera3D"
@onready var margin_container: MarginContainer = $"../HUD/MarginContainer"
@onready var player: Player = $".."

var gun: GunRes

var curr_gun: Node3D

func change_gun(to: GunRes):
	# clear previous gun
	for child in camera.get_children():
		child.queue_free()

	self.gun = to
	
	var new_gun = load(gun.gun_scene).new()

	var loaded_new_gun_model = load(gun.gun_model)
	var new_gun_model = loaded_new_gun_model.instantiate()
	camera.add_child(new_gun_model)
	new_gun_model.position = gun.model_cords

	# set guns runtime vars
	new_gun.camera_controller = camera
	new_gun.player = player
	new_gun.position = gun_cords
	new_gun.gun_stats = gun.gun_stats
	new_gun.gun_model = new_gun_model

	camera.add_child(new_gun)
	curr_gun = new_gun

func _ready() -> void:
	change_gun(load("res://resources/guns/pistol/pistol_res.tres"))

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("1"):
		change_gun(load("res://resources/guns/pistol/pistol_res.tres"))
	elif Input.is_action_just_pressed("2"):
		change_gun(load("res://resources/guns/rifle/rifle_res.tres"))
