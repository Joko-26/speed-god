extends Resource
class_name GunStats

@export var name: String
@export_enum("primary", "secondary") var gun_type: int
@export var bullet_speed: float
@export var dmg: float
@export var live_time: float
@export var mag_size: int
@export var pullout_time: float

@export_file_path("*bullet.tscn") var bullet_tscn

@export var reload_time: float

@export_group("automatic")
@export_custom(PROPERTY_HINT_GROUP_ENABLE, "") var automatic = false
@export var bullets_per_min: float

@export_group("manual")
@export_custom(PROPERTY_HINT_GROUP_ENABLE, "") var manual = false
@export var downtime: float

@export_subgroup("burst")
@export_custom(PROPERTY_HINT_GROUP_ENABLE, "") var burst = false
@export var amount: int
@export var delay: float
