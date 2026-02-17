extends Node2D
class_name TiamatAI

@export var enemy_name = "Tiamat"
@export var difficulty: int = 1
@export var time: float = 25.0

@onready var attack_interval = $TiamatTimer
@onready var bird = get_tree().get_first_node_in_group("bird")
@onready var intruder = get_tree().get_first_node_in_group("intruder")
@onready var wally = get_tree().get_first_node_in_group("wally")
@onready var tiamatSprite: AnimatedSprite2D = $Stages
@onready var tiamat_jumpscare: Sprite2D = $Jumpscare

enum states {SLEEPY, AWAKE, ANGRY}

var stage = 0	#progress through stages to attack generator/player
var rng := RandomNumberGenerator.new()
var player_in_room = false
var state: states = states.SLEEPY

signal attacked

func _ready() -> void:
	attack_interval.wait_time = time - difficulty
	attack_interval.start()
	
func set_state(newState : states):
	#if (state == SLEEPY and newState == AWAKE):
		#do stuff
	state = newState
	
func tiamat_progression():
	if state == states.SLEEPY:
		if difficulty != 0:
			stage+=1
			print("I'm comin to get ya!")
			tiamatSprite.set_frame(stage)
			if (stage > 4):
				set_state(states.AWAKE)
	elif state == states.AWAKE:
		bird.attack_interval.set_wait_time(randf_range(2.5,4.5))
		intruder.attack_interval.set_wait_time(randf_range(2.5,4.5))
		if get_tree().get_first_node_in_group("wally") != null:
			wally.attack_interval.set_wait_time(randf_range(2.5,2.75))
		#wizard.attack_interval.set_wait_time(randf_range(2,2.4))
		attack_interval.wait_time = 5
		print("Ya snooze ya lose!")
		%GenSmoke.emitting = true
		set_state(states.ANGRY)
	else:
		attack_check()

func attack_check() -> void:
	if (player_in_room):
		tiamat_jumpscare.visible = true
		print("Tiamat got you!")
		attacked.emit()
	
	
func tiamat_regress():
	if (state == states.SLEEPY):
		print("Awwww shucks...")
		if stage > 0:
			stage = 0
		tiamatSprite.set_frame(stage)
		attack_interval.stop()
		attack_interval.start()


func _on_tiamat_timer_timeout() -> void:
	tiamat_progression()

func _on_night_player_in_generator(state: bool) -> void:
	player_in_room = state
