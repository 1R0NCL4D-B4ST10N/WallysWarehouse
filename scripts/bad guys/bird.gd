extends Node2D
class_name BirdAI

@export var enemy_name := "The Bird"
@export var difficulty := 1
@export var start_id: int = 4
@export var ignored_mod: int = 2
@export var time: float = 5.0


@export var route := {
	4 : [3],
	3 : [4, 0, 7, 7, 7],
	0 : [3],
	7 : []
}

@onready var attack_interval: Timer = $BirdTimer
@onready var birdSprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var main := get_tree().current_scene
@onready var bump: AudioStreamPlayer = $"../bump"

signal attacked

var position_id := 4
var rng := RandomNumberGenerator.new()
var isClosed = false

#signal moved(enemy: EnemyAI, new_position: int)
#signal attacked(enemy: EnemyAI)

func _ready():
	rng.randomize()
	position_id = start_id
	position = get_tree().current_scene.cam_array[position_id].global_position
	attack_interval.wait_time = time
	attack_interval.start()
	handle_sprites(position_id)
	bump.volume_db = SaveLoad.SaveFileData.volume
	

func _on_bird_timer_timeout() -> void:
	movement_opportunity()

func is_watched() -> bool:
	return int(main.cam_id) == position_id
	
func movement_opportunity() -> void:
	var d := difficulty + (ignored_mod if !is_watched() else 0)
	var x := rng.randi_range(0,20)
	if (position_id == 3 && isClosed == true):
		position_id = 4
		position = get_tree().current_scene.cam_array[position_id].global_position
		handle_sprites(position_id)
		print("Bird is blocked!")
		bump.play()
	elif x < d && !is_watched():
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
	handle_sprites(position_id)
	#moved.emit(position_id)
	
	if position_id == 7:
		print("got you!")
		attacked.emit()

func handle_sprites(position_id):
	if (position_id == 3):
		birdSprite.set_frame(1)
		position.y += 106
		position.x -= 70
	elif (position_id == 4):
		birdSprite.set_frame(0)
		position.y += 125
		position.x -= 25
	elif (position_id == 7):
		birdSprite.set_frame(3)
		position.y += 100
		position.x -= 30
	else:
		birdSprite.set_frame(2)
		position.y += 110
		position.x -= 240
		


func _on_office_left_door_closed(doorState):
	isClosed = doorState
