extends Node3D

@export var bullet: String

@onready var camera_controller: Node3D = $".."
@onready var player: Player = $"../../.."
@onready var node_3d: Node3D = $"../Node3D"

var loaded_bullet

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loaded_bullet = load(bullet)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (
		Input.is_action_just_pressed("shoot")
	):
		var new_bullet = loaded_bullet.instantiate()

		player.get_parent().add_child(new_bullet)

		new_bullet.global_rotation = Vector3(
			camera_controller.global_rotation.x,
			player.global_rotation.y,
			0.0
		)

		print("cam glob")
		print(camera_controller.global_rotation)
		print("cam loc")
		print(camera_controller.rotation)
		print("pla glob")
		print(camera_controller.global_rotation)
		
		new_bullet.global_position = self.global_position
