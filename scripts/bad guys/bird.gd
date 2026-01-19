extends Node2D
class_name BirdAI

@export var enemy_name := "The Bird"
@export var difficulty := 7
@export var start_room: int = 4
@export var watched_mod: int = -4
@export var ignored_mod: int = 4


@export var route := {
	4 : [3, 4],
	3 : [3, 4, 0, 7],
	0 : [3, 7],
	7 : []
}

@onready var attack_interval: Timer = $BirdTimer
@onready var main := get_tree().current_scene

var start_id := 4
var position_id := 4
var rng := RandomNumberGenerator.new()

var can_move = [1,3,4,0] #can move through left side including at office

#signal moved(enemy: EnemyAI, new_position: int)
#signal attacked(enemy: EnemyAI)

func _ready():
	rng.randomize()
	position_id = start_id
	position = get_tree().current_scene.cam_array[position_id].global_position
	attack_interval.start()
	


func _on_bird_timer_timeout() -> void:
	movement_opportunity()

func is_watched() -> bool:
	return int(main.cam_id) == position_id
	
func movement_opportunity() -> void:
	var d := difficulty + (watched_mod if is_watched() else ignored_mod)
	var x := rng.randi_range(0,20)
	if x < d && !is_watched():
		move_forward()
	else:
		pass

func move_forward() -> void:
	var options: Array = route.get(position_id, [])
	if options.is_empty():
		return
	position_id = options[rng.randi_range(0, options.size() -1)]
	print(enemy_name + str(position_id) + str(options))
	position = get_tree().current_scene.cam_array[position_id].global_position
	#moved.emit(position_id)
	
	if position_id == 7:
		print("got you!")
		#attacked.emit(self)
	
