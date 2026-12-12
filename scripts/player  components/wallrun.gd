extends Node
class_name Wallrun

@onready var player: Player = $".."

func _physics_process(_delta: float) -> void:
	# Wall
	if player.is_on_wall() and player.state == player.States.WALLRUNNING:
		# walljump
		if Input.is_action_just_pressed("jump"):
			player.set_state(player.States.WALLJUMPING)
			player.velocity = player.get_wall_normal() * player.player_stats.WALLJUMP_VELOCITY
			player.velocity.y += player.player_stats.JUMP_VELOCITY * 1.2

	if (
		player.l_ray.is_colliding() 
		and !Input.is_action_pressed("jump")
		and !player.state == player.States.WALLJUMPING
		and !player.is_on_floor()
		and !Input.is_action_pressed("right")
	):
		var direction = (
			(player.transform.basis *
			Vector3(1, 0, 0))
			.normalized()
		)
		player.velocity.z = move_toward(
			player.velocity.z, 
			direction.y * player.player_stats.WALLRUN_FORCE, 
			player.player_stats.ACCELERATION
		)

	if (
		player.r_ray.is_colliding() 
		and !Input.is_action_pressed("jump")
		and !player.state == player.States.WALLJUMPING
		and !player.is_on_floor()
		and !Input.is_action_pressed("left")
	):
		var direction = (
			(player.transform.basis *
			Vector3(-1, 0, 0))
			.normalized()
		)
		player.velocity.z = move_toward(
			player.velocity.z, 
			direction.y * player.player_stats.WALLRUN_FORCE, 
			player.player_stats.ACCELERATION
		)

		# wall run
	if (player.l_ray.is_colliding() or player.r_ray.is_colliding()) and !player.is_on_floor():
		print("hey")
		if player.state != player.States.WALLRUNNING:
			player.set_state(player.States.WALLRUNNING)
			print("hey2")
	else:
		if player.state == player.States.WALLRUNNING:
			player.set_state(player.States.IDLE)
			print("hey3")
