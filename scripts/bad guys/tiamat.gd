extends Node2D

@onready var attack_interval = $TiamatTimer
@onready var bird = $Bird
@onready var intruder = $Intruder
@onready var wally = $Wally
@onready var wizard = $Wizard

var stage = 0	#progress through stages to attack generator/player
var is_broken = false

func tiamat_progression():
	if (!is_broken):
		stage+=1
		if (stage > 4):
			#TODO drain some power, speed up/randomize attack timers
			bird.attack_interval = randf_range(2.5,4.5)
			intruder.attack_interval = randf_range(2.5,4.5)
			wally.attack_interval = randf_range(2.5,2.75)
			wizard.attack_interval = randf_range(2,2.4)
			#print(str(bird.attack_interval) + " " + str(intruder.attack_interval) + " " + str(wally.attack_interval) + " " + str(wizard.attack_interval))
			stage = 0
			is_broken = true
