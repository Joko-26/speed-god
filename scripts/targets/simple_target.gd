extends Node3D

@onready var cpu_particles_3d: CPUParticles3D = $CPUParticles3D
@onready var animation_player: AnimationPlayer = $target/AnimationPlayer
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_static_body_3d_body_entered(body: Node3D) -> void:
	animation_player.play("hit")
	timer.start()
	$StaticBody3D/CollisionShape3D.disabled = true
	$AnimatableBody3D/CollisionShape3D2.disabled = true
	body.queue_free()

func _on_timer_timeout() -> void:
	animation_player.play("respawn")
	$StaticBody3D/CollisionShape3D.disabled = false
	$AnimatableBody3D/CollisionShape3D2.disabled = false


func _on_static_body_3d_area_entered(area: Area3D) -> void:
	animation_player.play("hit")
	timer.start()
	$StaticBody3D/CollisionShape3D.disabled = true
	$AnimatableBody3D/CollisionShape3D2.disabled = true
	area.get_parent().queue_free()
