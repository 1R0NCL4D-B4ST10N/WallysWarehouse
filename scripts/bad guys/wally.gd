extends Node2D

@export var enemy_name := "Wally"
@export var difficulty := 1
@export var start_room: int = 6

@onready var wally_timer = $WallyTimer

@export var route := {
	0 : [1,2,3,4,5,6,7,0],
	1 : [1,2,3,4,5,6,7,0],
	2 : [1,2,3,4,5,6,7,0],
	3 : [1,2,3,4,5,6,7,0],
	4 : [1,2,3,4,5,6,7,0],
	5 : [1,2,3,4,5,6,7,0],
	6 : [1,2,3,4,5,6,7,0],
	7 : [1,2,3,4,5,6,7,0]
}

var can_move = [1,2,3,4,5,6,7,0] #can move throughout the warehouse normally
var can_teleport = [1,2,3,5] #optional areas that he can teleport to
var start_id = 1
var position_id = 0
var rng = RandomNumberGenerator.new()

func _ready():
	rng.randomize()
	position_id = start_id
	position = get_tree().current_scene.cam_array[position_id].global_position
	wally_timer.start()
	



func _on_wally_timer_timeout() -> void:
	movement_opportunity()
	
func movement_opportunity() -> void:
	var d := difficulty
	var x := rng.randi_range(0,20)
	if x < d:
		move_forward()
		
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
