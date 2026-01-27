extends Node2D

@onready var background : ColorRect = $Background
@onready var ordering_task = $OrderingTask
@onready var typing_task = $TypingTask
@onready var trivia_task = $TriviaTask
@onready var back_button = $BackButton

var choice = -1


signal randomize_pos()
signal randomize_question()
signal randomize_sequence()
signal wally_mode()

func _on_ordering_button_pressed() -> void:
	handle_task_menu(false)
	ordering_task.visible = true
	emit_signal("randomize_pos")

func _on_trivia_button_pressed() -> void:
	handle_task_menu(false)
	trivia_task.visible = true
	emit_signal("randomize_question")

func _on_type_button_pressed() -> void:
	handle_task_menu(false)
	typing_task.visible = true
	emit_signal("randomize_sequence")
	
func handle_task_menu(is_visible : bool):
	background.visible = is_visible
	%OrderingTaskManager.visible = is_visible
	%TriviaManager.visible = is_visible
	%TypingManager.visible = is_visible
	back_button.visible = is_visible


func _on_ordering_task_go_back() -> void:
	handle_task_menu(true)
	ordering_task.visible = false


func _on_trivia_task_go_back() -> void:
	handle_task_menu(true)
	trivia_task.visible = false


func _on_typing_task_go_back() -> void:
	handle_task_menu(true)
	typing_task.visible = false


func _on_wally_button_pressed() -> void:
	var choice = randi_range(0,1)
	if (choice == 0):
		handle_task_menu(false)
		trivia_task.visible = true
		emit_signal("wally_mode")
	else:
		handle_task_menu(false)
		typing_task.visible = true
		emit_signal("wally_mode")


func _on_back_button_pressed() -> void:
	visible = false
