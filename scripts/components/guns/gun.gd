extends Node3D
class_name Gun

# important prerequisits
var camera_controller: Camera3D
var player: Player
var gun_stats: GunStats
var gun_model: GunModel

# runtime vars
var reload_timer: Timer
var bullets_left: int
var downtimer: Timer
var downtime : float
var pullout_timer: Timer

enum GunStates {SHOOTING, RELOADING, IDLE, DOWN}
var gun_state: GunStates = GunStates.DOWN

var loaded_bullet

func change_gun_state(to: GunStates):
	match gun_state:
		pass

	match to:
		GunStates.IDLE:
			gun_model.animator.play("idle")
		GunStates.RELOADING:
			gun_model.animator.play("reloading")

	gun_state = to

func _reloaded_gun():
	print("uhh why did i reload")
	bullets_left = gun_stats.mag_size
	change_gun_state(GunStates.IDLE)

func _reset_gun():
	change_gun_state(GunStates.IDLE)

func _ready():
	print(gun_stats)
	loaded_bullet = load(gun_stats.bullet_tscn)
	bullets_left = gun_stats.mag_size

	reload_timer = Timer.new()
	add_child(reload_timer)
	
	reload_timer.wait_time = gun_stats.reload_time
	reload_timer.timeout.connect(_reloaded_gun)
	reload_timer.autostart = false
	reload_timer.one_shot = true

	# calculate downtime based on firing mode
	if gun_stats.manual:
		downtime = gun_stats.downtime
	else:
		downtime = 60 / gun_stats.bullets_per_min

	print(downtime)

	downtimer = Timer.new()
	add_child(downtimer)

	downtimer.wait_time = downtime
	downtimer.timeout.connect(_reset_gun)
	downtimer.autostart = false
	downtimer.one_shot = true


	pullout_timer = Timer.new()
	add_child(pullout_timer)

	pullout_timer.wait_time = gun_stats.pullout_time
	pullout_timer.timeout.connect(_reset_gun)
	pullout_timer.autostart = false
	pullout_timer.one_shot = true

	pullout_timer.start()
	# gun_model.animator.play("pulling-out")

func _reload():
	if (
		!reload_timer.time_left > 0 
		and !gun_state == GunStates.RELOADING 
		and bullets_left == 0
	):
		reload_timer.start()
		change_gun_state(GunStates.RELOADING)
		gun_model.animator.play("reloading")
	
func _shoot_bullet():
		gun_model.animator.play("shooting")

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

func _burst_bullets():
	gun_model.animator.play("shooting")

	for i in range(gun_stats.amount):
		if (gun_state != GunStates.RELOADING):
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

			if bullets_left == 0:
				_reload()
				break
			else:
				bullets_left -= 1

		else:
			break

		await get_tree().create_timer(gun_stats.delay).timeout

func _process(_delta: float):
	if gun_stats.automatic and Input.is_action_pressed("shoot"):
		if gun_state == GunStates.IDLE and bullets_left >= 1:
			_shoot_bullet()

		elif bullets_left == 0:
			reload_timer.start()
			change_gun_state(GunStates.RELOADING)
			gun_model.animator.play("reloading")

	if gun_stats.manual and Input.is_action_just_pressed("shoot"):
		if gun_stats.burst: 
			
			if gun_state == GunStates.IDLE and bullets_left >= 1:
				_burst_bullets()

			elif bullets_left == 0:
				_reload()
		else:
			if gun_state == GunStates.IDLE and bullets_left >= 1:
				_shoot_bullet()

			elif bullets_left == 0:
				_reload()
				
	if bullets_left == 0:
		_reload()
