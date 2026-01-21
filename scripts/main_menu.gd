extends Node2D

var tutorialBool: bool = true
var currentNight: int = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_continue_game_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/night.tscn")


func _on_new_game_pressed() -> void:
	currentNight = 1
	get_tree().change_scene_to_file("res://scenes/night.tscn")


func _on_options_pressed() -> void:
	%ContinueGame.visible = false
	%NewGame.visible = false
	%Options.visible = false
	%Quit.visible = false
	%Tutorial.visible = true
	%Back.visible = true


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	%ContinueGame.visible = true
	%NewGame.visible = true
	%Options.visible = true
	%Quit.visible = true
	%Tutorial.visible = false
	%Back.visible = false


func _on_tutorial_toggled(toggled_on: bool) -> void:
	if (toggled_on):
		tutorialBool = true
	else:
		tutorialBool = false
