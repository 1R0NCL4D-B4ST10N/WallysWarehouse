extends Node2D
class_name Enemy

@export var difficulty := 8
@export var start_room := 0

var room_id: int
var rng := RandomNumberGenerator.new()

@onready var main := get_tree().current_scene

signal moved(new_room: int)
signal attacked()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rng.randomize()
	room_id = start_room
	

func is_watched() -> bool:
	return int(main.cam_id) == room_id
	
func movement_opportunity(_delta: float) -> void:
	pass
	
