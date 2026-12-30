extends CanvasLayer

@onready var gun_state: Label = $"gun state"
@onready var mag_size: Label = $"mag size"

@onready var shooting: Shooting = $"../Shooting"

var gun: Gun

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	gun = shooting.curr_gun
	if (gun):
		mag_size.text = str(gun.bullets_left) + "/" + str(gun.gun_stats.mag_size)
		gun_state.text = str(gun.GunStates.find_key(gun.gun_state))
