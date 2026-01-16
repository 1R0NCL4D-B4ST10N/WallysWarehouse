extends Node2D

signal cameraOpened
signal generatorTravel


func _on_camera_button_pressed() -> void:
	cameraOpened.emit()


func _on_generator_button_pressed() -> void:
	generatorTravel.emit()
