extends Node2D
class_name Enemy

@export var enemy_name := "Enemy"
@export var difficulty := 1
@export var start_id := 0
@export var time: float = 5.0

signal attacked

var isClosed = false
var position_id: int
var rng := RandomNumberGenerator.new()

@onready var main := get_tree().current_scene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rng.randomize()
	position_id = start_id
	
func _init(enemy_name, difficulty, start_id, time) -> void:
	enemy_name = enemy_name
	difficulty = difficulty
	start_id = start_id
	time = time
	
func is_watched() -> bool:
	return int(main.cam_id) == position_id
	



	
