extends Node2D

@export var enemy_name = "Tiamat"
@export var difficulty: int = 1
@export var time: float = 15.0

@onready var attack_interval = $TiamatTimer
@onready var bird = get_tree().get_first_node_in_group("bird")
@onready var intruder = get_tree().get_first_node_in_group("intruder")
@onready var wally = get_tree().get_first_node_in_group("wally")
@onready var tiamatSprite: AnimatedSprite2D = $AnimatedSprite2D

var stage = 0	#progress through stages to attack generator/player
var rng := RandomNumberGenerator.new()
var is_broken = false

func _ready() -> void:
	attack_interval.wait_time = time
	attack_interval.start()
	
	
func tiamat_progression():
	if (!is_broken && difficulty > 0):
		stage+=1
		print("I'm a comin to getcha!")
		tiamatSprite.set_frame(stage)
		if (stage > 4):
			#TODO drain some power, speed up/randomize attack timers
			bird.attack_interval.set_wait_time(randf_range(2.5,4.5))
			intruder.attack_interval.set_wait_time(randf_range(2.5,4.5))
			wally.attack_interval.set_wait_time(randf_range(2.5,2.75))
			#wizard.attack_interval.set_wait_time(randf_range(2,2.4))
			print(str(bird.attack_interval.get_wait_time()) + " " + str(intruder.attack_interval.get_wait_time()) + " " + str(wally.attack_interval.get_wait_time())) #+ " " + str(wizard.attack_interval))
			is_broken = true
			attack_interval.wait_time = 5
			print("Ya snooze ya lose!")
			%GenSmoke.emitting = true
	elif (difficulty > 0):
		movement_opportunity()

func movement_opportunity() -> void:
	var d := difficulty
	var x := rng.randi_range(0,20)
	if x < d:
		position = get_tree().current_scene.cam_array[7].global_position
		handle_sprites(6)
	else:
		pass
	
	
func tiamat_regress():
	if (!is_broken):
		print("Awwww shucks...")
		if stage > 0:
			stage = 0
		tiamatSprite.set_frame(stage)
		attack_interval.stop()
		attack_interval.start()


func _on_tiamat_timer_timeout() -> void:
	tiamat_progression()

func handle_sprites(frame):
	pass
