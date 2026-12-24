extends Node
class_name Shooting

@export var gun_cords: Vector3

@onready var camera: Camera3D = $"../cameraController/Camera3D"
@onready var margin_container: MarginContainer = $"../HUD/MarginContainer"
@onready var player: Player = $".."

var gun: GunRes

var curr_gun: Node3D

func change_gun(to: GunRes):
    self.gun = to
    
    var new_gun = load(gun.gun_scene)
    new_gun.instantiate()

    # set guns runtime vars
    new_gun.camera_controller = camera
    new_gun.player = player
    new_gun.position = gun_cords
    new_gun.gun_stats = gun.gun_stats

    camera.add_child(new_gun)
    curr_gun = new_gun
