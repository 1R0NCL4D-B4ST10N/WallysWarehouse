extends Node2D

@onready var continue_game: Button = $Continue
@onready var tutorial: CheckButton = $Tutorial
@onready var new_game: Button = $NewGame
@onready var options: Button = $Options
@onready var quit: Button = $Quit
@onready var back: Button = $Back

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
	continue_game.visible = false
	new_game.visible = false
	options.visible = false
	quit.visible = false
	tutorial.visible = true
	back.visible = true


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	continue_game.visible = true
	new_game.visible = true
	options.visible = true
	quit.visible = true
	tutorial.visible = false
	back.visible = false


func _on_tutorial_toggled(toggled_on: bool) -> void:
	if (toggled_on):
		tutorialBool = true
	else:
		tutorialBool = false
