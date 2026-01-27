extends Node2D

@onready var officeSprite: AnimatedSprite2D = $AnimatedSprite2D

@onready var leftDoorClosed: bool = false
@onready var rightDoorClosed: bool = false
@onready var taskMenu = $TaskMenu
@onready var door_open: AudioStreamPlayer = $door_open
@onready var door_close: AudioStreamPlayer = $door_close

signal left_door_closed(bool)
signal right_door_closed(bool)
signal cameraOpened
signal generatorTravel

func _ready() -> void:
	door_close.volume_linear = SaveLoad.SaveFileData.volume
	door_open.volume_linear = SaveLoad.SaveFileData.volume

func _on_left_door_button_button_down() -> void:
	leftDoorClosed = true
	officeSprite.set_frame(1)
	door_close.play()
	left_door_closed.emit(leftDoorClosed)
	
func _on_left_door_button_button_up() -> void:
	leftDoorClosed = false
	officeSprite.set_frame(0)
	door_open.play()
	left_door_closed.emit(leftDoorClosed)

func _on_right_door_button_button_down() -> void:
	rightDoorClosed = true
	officeSprite.set_frame(2)
	door_close.play()
	right_door_closed.emit(rightDoorClosed)

func _on_right_door_button_button_up() -> void:
	rightDoorClosed = false
	officeSprite.set_frame(0)
	door_open.play()
	right_door_closed.emit(rightDoorClosed)


func _on_camera_button_pressed() -> void:
	cameraOpened.emit()


func _on_generator_button_pressed() -> void:
	generatorTravel.emit()


func _on_task_button_pressed() -> void:
	taskMenu.visible = true
