extends Node2D
class_name IntruderAI

@export var enemy_name := "The Intruder"
@export var difficulty := 1
@export var start_id: int = 6
@export var time: float = 5.0

@onready var attack_interval = $IntruderTimer
@onready var intruderSprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var bump: AudioStreamPlayer = $"../bump"

signal attacked

var isClosed = false

@export var route := {
	#0 : [3, 7],
	#1 : [4, 6, 1],
	2 : [5],
	#3 : [3, 4, 0, 7],
	#4 : [3, 4],
	5 : [6, 2, 7, 7, 7],
	6 : [5],
	7 : []
}

var position_id := 0
var rng := RandomNumberGenerator.new()

@onready var main := get_tree().current_scene

func _ready():
	rng.randomize()
	position_id = start_id
	position = get_tree().current_scene.cam_array[position_id].global_position
	attack_interval.wait_time = time
	attack_interval.start()
	handle_sprites(position_id)
	bump.volume_db = SaveLoad.SaveFileData.volume


func _on_intruder_timer_timeout() -> void:
	movement_opportunity()

func movement_opportunity() -> void:
	var d := difficulty
	var x := rng.randi_range(0,20)
	if (position_id == 5 && isClosed == true):
		position_id = 6
		position = get_tree().current_scene.cam_array[position_id].global_position
		handle_sprites(position_id)
		print("Intruder is blocked!")
		bump.play()
	elif x < d:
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
	handle_sprites(position_id)
	if position_id == 7:
		print("got you!")
		attacked.emit()
		
func handle_sprites(position_id):
	if (position_id == 6):
		intruderSprite.set_frame(0)
		scale = Vector2(3,3)
		position.y += 95
		position.x -= 45
	elif (position_id == 5):
		intruderSprite.set_frame(1)
		scale = Vector2(4,4)
		position.y -= 100
		position.x += 78
	elif (position_id == 2):
		intruderSprite.set_frame(2)
		scale = Vector2(4.5,4.5)
		position.y -= 140
		position.x += 90
	else:
		intruderSprite.set_frame(3)
		scale = Vector2(4.5,4.5)
		position.y += 15
		position.x += 210


func _on_office_right_door_closed(doorState):
	isClosed = doorState
