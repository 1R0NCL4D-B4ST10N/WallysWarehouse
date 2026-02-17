extends Node2D


@export var nightArray: Array[PackedScene]=[]

var tutorialBool: bool = true
var volume: float = 1.0
var currentNight: int = 0
var complete: bool = false

@onready var tutorial_button: CheckButton = $Tutorial
@onready var volume_slider: HSlider = $Volume
@onready var ambience: AudioStreamPlayer = $ambience


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SaveLoad._load()
	volume = SaveLoad.SaveFileData.volume
	volume_slider.value = SaveLoad.SaveFileData.volume
	AudioServer.set_bus_volume_db(0, linear_to_db(volume))
	tutorialBool = SaveLoad.SaveFileData.tutorial
	tutorial_button.set_pressed_no_signal(SaveLoad.SaveFileData.tutorial)
	currentNight = SaveLoad.SaveFileData.night
	if currentNight == 4:
		%CustomNightMenu.visible = true
		
	
	print(tutorialBool)
	print(volume)
	print(currentNight)
	

func _process(delta: float) -> void:
	if (!ambience.playing):
		ambience.play()



func _on_continue_game_pressed() -> void:
	currentNight = SaveLoad.SaveFileData.night
	get_tree().change_scene_to_packed(nightArray[currentNight])
	AudioServer.set_bus_volume_db(0, linear_to_db(volume))


func _on_new_game_pressed() -> void:
	currentNight = 0
	SaveLoad.SaveFileData.night = 0
	SaveLoad._save()
	get_tree().change_scene_to_packed(nightArray[currentNight])


func _on_options_pressed() -> void:
	%ContinueGame.visible = false
	%NewGame.visible = false
	%Options.visible = false
	%Quit.visible = false
	%Tutorial.visible = true
	%Back.visible = true
	%Volume.visible = true
	%VolumeLabel.visible = true


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	%ContinueGame.visible = true
	%NewGame.visible = true
	%Options.visible = true
	%Quit.visible = true
	%Tutorial.visible = false
	%Back.visible = false
	%Volume.visible = false
	%VolumeLabel.visible = false

func _on_tutorial_toggled(toggled_on: bool) -> void:
	if (toggled_on):
		tutorialBool = true
	else:
		tutorialBool = false
	SaveLoad.SaveFileData.tutorial = tutorialBool
	SaveLoad._save()

func _on_volume_value_changed(value: float) -> void:
	volume = value
	SaveLoad.SaveFileData.volume = volume
	AudioServer.set_bus_volume_db(0, linear_to_db(volume))
	SaveLoad._save()
