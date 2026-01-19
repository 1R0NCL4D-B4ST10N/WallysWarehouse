extends Node2D

@export var cam_array : Array[Camera2D]=[]

@export var cameraOverlay := Control

@onready var tiamat: Node2D = $Generator/Tiamat


var cam_id := 0
var lastCam := 0

func _ready() -> void:
	cam_array.get(7).make_current()
	%GenSmoke.emitting = false

func handle_cams(switch_index):
	var chosen = cam_array.get(switch_index)
	chosen.make_current()


func _on_camera_overlay_switch_cameras(int: Variant) -> void:
	cam_id = int
	var chosen = cam_array.get(int)
	chosen.make_current()
	if (int < 7):
		cameraOverlay.global_position = Vector2(chosen.global_position.x - 576, chosen.global_position.y -324)
		lastCam = cam_id
	

func _on_camera_button_pressed() -> void:
	var chosen = cam_array.get(lastCam)
	chosen.make_current()
	cameraOverlay.global_position = Vector2(chosen.global_position.x - 576, chosen.global_position.y -324)
	cam_id = lastCam


func _on_generator_button_pressed() -> void:
	cam_array.get(8).make_current()


func _on_flash_button_pressed() -> void:
	tiamat.tiamat_regress()


func _on_office_button_pressed() -> void:
	cam_array.get(7).make_current()
