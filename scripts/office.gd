extends Node2D

@onready var officeSprite: AnimatedSprite2D = $AnimatedSprite2D

@onready var leftDoorClosed: bool = false
@onready var rightDoorClosed: bool = false

func _on_left_door_button_button_down() -> void:
	leftDoorClosed = true
	officeSprite.set_frame(1)
	
	
func _on_left_door_button_button_up() -> void:
	leftDoorClosed = false
	officeSprite.set_frame(0)
	

func _on_right_door_button_button_down() -> void:
	rightDoorClosed = true
	officeSprite.set_frame(2)


func _on_right_door_button_button_up() -> void:
	rightDoorClosed = false
	officeSprite.set_frame(0)
