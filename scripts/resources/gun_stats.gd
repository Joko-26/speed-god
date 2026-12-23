extends Resource
class_name GunStats

@export var bullet_speed: float
@export var dmg: float
@export var live_time: float
@export var mag_size: int

@export_file_path("*bullet.tscn") var bullet_tscn

@export var reload_time: float

@export_group("automatic")
@export_custom(PROPERTY_HINT_GROUP_ENABLE, "") var automatic = false
@export var bullets_per_min: float

@export_group("manual")
@export_custom(PROPERTY_HINT_GROUP_ENABLE, "") var manual = false
@export var downtime: float
