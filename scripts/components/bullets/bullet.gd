extends CharacterBody3D
class_name Bullet
 
@export var timer: Timer
@export var hitbox: Area3D

@export_category("values")
@export var lifetime := 200.0
@export var speed := 200.0

var moving = true

func hit_area(area) -> void:
	pass


func hit_body(body) -> void:
	pass

func _ready() -> void:
	# lets bullets die after certain amount of time
	timer.wait_time = lifetime
	timer.timeout.connect(queue_free)
	timer.start()

	# check for hits
	hitbox.area_entered.connect(hit_area)
	hitbox.body_entered.connect(hit_body)


func _physics_process(delta: float) -> void:
	if moving:
		var direction = (transform.basis * Vector3(0, 0, -1)).normalized()
		velocity += direction * speed
	else:
		velocity = Vector3(0, 0, 0)

	move_and_collide(velocity * delta)
