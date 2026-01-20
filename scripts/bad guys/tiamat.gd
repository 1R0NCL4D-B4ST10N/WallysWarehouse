extends Node2D

@onready var attack_interval = $TiamatTimer
@onready var bird = get_tree().get_first_node_in_group("bird")
@onready var intruder = get_tree().get_first_node_in_group("intruder")
@onready var wally = get_tree().get_first_node_in_group("wally")
#@onready var wizard = $Wizard
@onready var tiamatSprite: AnimatedSprite2D = $AnimatedSprite2D

var stage = 0	#progress through stages to attack generator/player
var is_broken = false

func tiamat_progression():
	if (!is_broken):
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
			attack_interval.stop()
			print("Ya snooze ya lose!")
			%GenSmoke.emitting = true

func tiamat_regress():
	if (!is_broken):
		print("Awwww shucks...")
		if stage > 0:
			stage-=1
		tiamatSprite.set_frame(stage)
		attack_interval.stop()
		attack_interval.start()


func _on_tiamat_timer_timeout() -> void:
	tiamat_progression()
