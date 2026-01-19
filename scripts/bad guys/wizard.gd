extends Node2D
class_name WizardAI

@export var enemy_name := "The Wizard"
@export var difficulty := 3

@onready var attack_interval = $WizardTimer
#can attack any of these cameras. normally would do 1-7 rand
#but we gotta keep track of what can/cannot be attacked(how many popups on 1 camera?)
var can_attack = [0,1,2,3,4,5,6]


func _on_wizard_timer_timeout() -> void:
	pass # Replace with function body.
