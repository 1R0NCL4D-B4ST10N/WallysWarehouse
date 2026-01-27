extends Node2D
class_name WallyAI

@export var enemy_name := "Wally"
@export var difficulty := 1
@export var start_id: int = 3
@export var time: float = 3.0

@onready var attack_interval = $WallyTimer
@onready var wallySprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var bump: AudioStreamPlayer = $"../bump"

signal attacked

var position_id = 1
var past_pos = 1
var has_got_you = false
var rightIsClosed = false
var leftIsClosed = false
var rng = RandomNumberGenerator.new()

func _ready():
	rng.randomize()
	position_id = start_id
	position = get_tree().current_scene.cam_array[position_id].global_position
	attack_interval.wait_time = time
	attack_interval.start()
	handle_sprites(position_id)

func _on_wally_timer_timeout() -> void:
	movement_opportunity()
	
func movement_opportunity() -> void:
	var d := difficulty
	var x := rng.randi_range(0,20)
	if (position_id == 5 && rightIsClosed == true):
		position_id = 1
		position = get_tree().current_scene.cam_array[position_id].global_position
		handle_sprites(position_id)
		print("Wally is blocked! (Right)")
		bump.play()
	elif (position_id == 3 && leftIsClosed == true):
		position_id = 1
		position = get_tree().current_scene.cam_array[position_id].global_position
		handle_sprites(position_id)
		print("Wally is blocked! (Left)")
		bump.play()
	else:
		if (x < d):
			move_forward()
func move_forward() -> void:
	if (!has_got_you):
		while (past_pos == position_id):
			if (position_id == 3 || position_id == 5):
				position_id = 7
				has_got_you = true
				attacked.emit()
			else:
				position_id = rng.randi_range(0, 7)
		print(enemy_name + str(position_id))
		position = get_tree().current_scene.cam_array[position_id].global_position
		#moved.emit(position_id)
		handle_sprites(position_id)
	if position_id == 7 && !has_got_you:
		print("task time!")
		#has_got_you = true
		#attacked.emit
	past_pos = position_id

#NOTICE: This function will need to be replaced with something more simple
#it would be way easier in terms of scaling if we didnt have all of these ifs

func handle_sprites(position_id):
	wallySprite.flip_h = false
	if (position_id == 1):
		wallySprite.set_frame(0)
		scale = Vector2(2.75,2.75)
		position.y += 150
	elif (position_id == 6):
		wallySprite.set_frame(4)
		scale = Vector2(2.75,2.75)
		position.y += 100
		position.x += 200
		wallySprite.flip_h = true
	elif (position_id == 4):
		wallySprite.set_frame(1)
		scale = Vector2(2.75,2.75)
		position.y += 100
		position.x += 435
		wallySprite.flip_h = true
	elif (position_id == 5):
		wallySprite.set_frame(5)
		scale = Vector2(5,5)
		position.y += 147
		position.x += 525
	elif (position_id == 3):
		wallySprite.set_frame(6)
		scale = Vector2(4,4)
		position.y += 185
		position.x += 240
	elif (position_id == 0):
		wallySprite.set_frame(2)
		scale = Vector2(4,4)
		position.y += 100
		position.x += 100
	elif (position_id == 2):
		wallySprite.set_frame(3)
		scale = Vector2(4.5,4.5)
		position.y += 0
		position.x -= 195
	elif (position_id == 7 && !has_got_you):
		wallySprite.set_frame(7)
		scale = Vector2(4,4)
		position.y += 8
		position.x += 200
	else:
		wallySprite.set_frame(8)
		scale = Vector2(4,4)
		position.y += 100
		position.x -= 25
		
func _on_office_right_door_closed(doorState):
	rightIsClosed = doorState
func _on_office_left_door_closed(doorState):
	leftIsClosed = doorState
