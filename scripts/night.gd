extends Node2D

@export var cam_array : Array[Camera2D]=[]
@export var cameraOverlay := Control

@onready var tutorial: Label = $Office/Tutorial
@onready var timer: Timer = $Timer
@onready var jumpscare: AudioStreamPlayer = $jumpscare
@onready var ambience: AudioStreamPlayer = $ambience
@onready var tiamat: TiamatAI = $Tiamat
@onready var bird: BirdAI = $Bird
@onready var intruder: IntruderAI = $Intruder
@onready var wally: WallyAI = $Wally


signal player_in_generator(state : bool)

const MAIN_MENU = preload("uid://0fdx6cqhpmyg")

var cam_id := 0
var lastCam := 0

func _ready() -> void:
	cam_array.get(7).make_current()
	%GenSmoke.emitting = false
	if SaveLoad.SaveFileData.tutorial == true:
		tutorial.visible = true
	else:
		tutorial.visible = false
	jumpscare.volume_db = SaveLoad.SaveFileData.volume
	ambience.volume_db = SaveLoad.SaveFileData.volume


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
	


func _on_flash_button_pressed() -> void:
	if get_tree().get_first_node_in_group("tiamat") != null:
		var tiamat = get_tree().get_first_node_in_group("tiamat")
		tiamat.tiamat_regress()


func _on_office_button_pressed() -> void:
	cam_array.get(7).make_current()
	player_in_generator.emit(false)



func _on_office_camera_opened() -> void:
	var chosen = cam_array.get(lastCam)
	chosen.make_current()
	cameraOverlay.global_position = Vector2(chosen.global_position.x - 576, chosen.global_position.y -324)
	cam_id = lastCam


func _on_office_generator_travel() -> void:
	cam_array.get(8).make_current()
	player_in_generator.emit(true)


func _on_timer_timeout() -> void:
	if SaveLoad.SaveFileData.night < 4:
		SaveLoad.SaveFileData.night += 1
	SaveLoad._save()
	get_tree().change_scene_to_packed(MAIN_MENU)


func _on_intruder_attacked() -> void:
	cam_array.get(7).make_current()
	intruder.intruderSprite.z_index = 500
	jumpscare.play()
	print("You died!")
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_packed(MAIN_MENU)


func _on_bird_attacked() -> void:
	cam_array.get(7).make_current()
	bird.birdSprite.z_index = 500
	jumpscare.play()
	print("You died!")
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_packed(MAIN_MENU)


func _on_tiamat_attacked() -> void:
	cam_array.get(8).make_current()
	tiamat.tiamatSprite.z_index = 500
	jumpscare.play()
	print("You died!")
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_packed(MAIN_MENU)


func _on_wally_attacked() -> void:
	cam_array.get(7).make_current()
	wally.wallySprite.z_index = 1000
	jumpscare.play()
	print("You died!")
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_packed(MAIN_MENU)
