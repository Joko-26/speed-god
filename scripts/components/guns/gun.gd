extends Node3D

var camera_controller: Camera3D
var player: Player
var gun_stats: GunStats

var reload_timer: Timer
var bullets_left: int
var downtimer: Timer

enum GunStates {SHOOTING, RELOADING, IDLE, DOWN}
var gun_state: GunStates = GunStates.IDLE

var loaded_bullet

func change_gun_state(to: GunStates):
	match gun_state:
		GunStates.RELOADING: {
			bullets_left = GunStats.mag_size
		}

	match to:
		pass

	gun_state = to

func _ready() -> void:
	loaded_bullet = load(GunStats.bullet_tscn)

	var reload_timer = (
		get_tree()
		.create_timer(gun_stats.reload_time)
		.timeout
		.connect(change_gun_state(GunStates.IDLE))
	)
	reload_timer.autostart = false
	reload_timer.one_shot = true

	var downtimer = (
		get_tree()
		.create_timer(gun_stats.downtime)
		.timeout
		.connect(change_gun_state(GunStates.IDLE))
	)
	downtimer.autostart = false
	downtimer.one_shot = true
	
func _shoot_bullet():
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

		bullets_left -= 1
		downtimer.start()
		gun_state = GunStates.DOWN

func _process(_delta: float):
	if gun_stats.automatic and Input.is_action_pressed("shoot"):
		if gun_state == GunStates.IDLE and bullets_left >= 1:
			_shoot_bullet()

		elif bullets_left == 0:
			reload_timer.start()
			gun_state = GunStates.RELOADING
	if gun_stats.manual and Input.is_action_just_pressed("shoot"):
		if gun_state == GunStates.IDLE and bullets_left >= 1:
			_shoot_bullet()

		elif bullets_left == 0:
			reload_timer.start()
			gun_state = GunStates.RELOADING