extends Node3D

@export var bullet: String

@onready var camera_controller: Node3D = $"../.."
@onready var player: Player = $"../../.."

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

		new_bullet.global_position = self.global_position

		var rot = new_bullet.transform.basis.get_euler()

		var rot_cam = camera_controller.transform.basis.get_euler()
		var rot_player = player.transform.basis.get_euler()

		rot.x = rot_cam.x
		rot.y = rot_player.y
		rot.z = rot_player.z

		new_bullet.transform.basis = Basis.from_euler(rot)

		print(global_transform.basis)

		player.get_parent().add_child(new_bullet)
