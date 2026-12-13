extends Bullet
@onready var blob: MeshInstance3D = $blob
@onready var bullet_body: MeshInstance3D = $body

func hit_body(body) -> void:
	moving = false
	blob.visible = true
	bullet_body.visible = false
	print("hit")
	print(body)
