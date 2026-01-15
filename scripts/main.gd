extends Node2D

@export var cam_array : Array[Camera2D]=[]

@export var cameraOverlay := Control

#@onready var bird: BirdEnemy = $scenes/bad_guys/bird.tscn

var cam_id := 7


func handle_cams(switch_index):
	var chosen = cam_array.get(switch_index)
	chosen.make_current()


func _on_camera_overlay_switch_cameras(int: Variant) -> void:
	cam_id = int
	var chosen = cam_array.get(int)
	chosen.make_current()
	if (int < 7):
		cameraOverlay.global_position = Vector2(chosen.global_position.x - 576, chosen.global_position.y -324)
