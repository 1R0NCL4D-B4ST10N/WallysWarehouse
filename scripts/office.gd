extends Node2D

@onready var officeSprite: AnimatedSprite2D = $AnimatedSprite2D

@onready var leftDoorClosed: bool = false
@onready var rightDoorClosed: bool = false

signal left_door_closed(bool)
signal right_door_closed(bool)
signal cameraOpened
signal generatorTravel

func _on_left_door_button_button_down() -> void:
	leftDoorClosed = true
	officeSprite.set_frame(1)
	left_door_closed.emit(leftDoorClosed)
	
func _on_left_door_button_button_up() -> void:
	leftDoorClosed = false
	officeSprite.set_frame(0)
	left_door_closed.emit(leftDoorClosed)

func _on_right_door_button_button_down() -> void:
	rightDoorClosed = true
	officeSprite.set_frame(2)
	right_door_closed.emit(rightDoorClosed)

func _on_right_door_button_button_up() -> void:
	rightDoorClosed = false
	officeSprite.set_frame(0)
	right_door_closed.emit(rightDoorClosed)


func _on_camera_button_pressed() -> void:
	cameraOpened.emit()


func _on_generator_button_pressed() -> void:
	generatorTravel.emit()
