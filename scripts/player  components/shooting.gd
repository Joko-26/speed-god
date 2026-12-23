extends Node
class_name Shooting

@export var gun_cords: Vector3

@onready var camera: Camera3D = $"../cameraController/Camera3D"
@onready var margin_container: MarginContainer = $"../HUD/MarginContainer"
@onready var player: Player = $".."

var gun: GunRes

var curr_shooter: Node3D

func change_gun(to: GunRes):
    self.gun = to
    
    var new_shooter = load(gun.gun_scene)
    new_shooter.instantiate()
    new_shooter.position = gun_cords
    camera.add_child(new_shooter)
    curr_shooter = new_shooter

func _process(delta: float) -> void:
    if (
        Input.is_action_pressed("shoot")
    ):
        curr_shooter.shoot()