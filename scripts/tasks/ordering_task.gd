extends Node2D

signal go_back

var current_val = -1

var first_swap = -1
var second_swap = -1

var first_pos = -1
var second_pos = -1

var first_button = -1
var second_button = -1

@onready var zero_button: Button = $Buttons/ZeroButton
@onready var one_button: Button = $Buttons/OneButton
@onready var two_button: Button = $Buttons/TwoButton
@onready var three_button: Button = $Buttons/ThreeButton
@onready var four_button: Button = $Buttons/FourButton
@onready var five_button: Button = $Buttons/FiveButton
@onready var six_button: Button = $Buttons/SixButton
@onready var seven_button: Button = $Buttons/SevenButton
@onready var eight_button: Button = $Buttons/EightButton
@onready var nine_button: Button = $Buttons/NineButton

var buttons = []
var is_completed = false

func _ready() -> void:
	randomize_pos()

func _on_back_button_pressed():
	#for some reason reset buttons in this way only works after called twice
	reset_buttons()
	reset_buttons()
	emit_signal("go_back")

#currently W.I.P due to null refs
func randomize_pos():
	#this code should hopefully be temporary due to how much it takes
	#up, but it does handle the null refs
	buttons.append(zero_button)
	buttons.append(one_button)
	buttons.append(two_button)
	buttons.append(three_button)
	buttons.append(four_button)
	buttons.append(five_button)
	buttons.append(six_button)
	buttons.append(seven_button)
	buttons.append(eight_button)
	buttons.append(nine_button)
	while !buttons.is_empty():
		first_swap = randi_range(0,buttons.size()-1)
		second_swap = randi_range(0,buttons.size()-1)
		while first_swap == second_swap:
			second_swap = randi_range(0,buttons.size()-1)
		
		first_button = buttons.get(first_swap)
		second_button = buttons.get(second_swap)
		first_pos = first_button.position
		second_pos = second_button.position
		first_button.position = second_pos
		second_button.position = first_pos
		buttons.erase(first_button)
		buttons.erase(second_button)

func reset_buttons():
	current_val = -1
	zero_button.disabled = false
	one_button.disabled = false
	two_button.disabled = false
	three_button.disabled = false
	four_button.disabled = false
	five_button.disabled = false
	six_button.disabled = false
	seven_button.disabled = false
	eight_button.disabled = false
	nine_button.disabled = false
	zero_button.button_pressed = false
	one_button.button_pressed = false
	two_button.button_pressed = false
	three_button.button_pressed = false
	four_button.button_pressed = false
	five_button.button_pressed = false
	six_button.button_pressed = false
	seven_button.button_pressed = false
	eight_button.button_pressed = false
	nine_button.button_pressed = false

func _on_zero_button_toggled(toggled_on: bool) -> void:
	if current_val == -1:
		current_val = 0
		zero_button.disabled = true
	else:
		reset_buttons()

func _on_one_button_toggled(toggled_on: bool) -> void:
	if current_val == 0:
		current_val = 1
		one_button.disabled = true
	else:
		reset_buttons()

func _on_two_button_toggled(toggled_on: bool) -> void:
	if current_val == 1:
		current_val = 2
		two_button.disabled = true
	else:
		reset_buttons()

func _on_three_button_toggled(toggled_on: bool) -> void:
	if current_val == 2:
		current_val = 3
		three_button.disabled = true
	else:
		reset_buttons()

func _on_four_button_toggled(toggled_on: bool) -> void:
	if current_val == 3:
		current_val = 4
		four_button.disabled = true
	else:
		reset_buttons()

func _on_five_button_toggled(toggled_on: bool) -> void:
	if current_val == 4:
		current_val = 5
		five_button.disabled = true
	else:
		reset_buttons()

func _on_six_button_toggled(toggled_on: bool) -> void:
	if current_val == 5:
		current_val = 6
		six_button.disabled = true
	else:
		reset_buttons()

func _on_seven_button_toggled(toggled_on: bool) -> void:
	if current_val == 6:
		#get your laughs out now
		current_val = 7
		seven_button.disabled = true
	else:
		reset_buttons()

func _on_eight_button_toggled(toggled_on: bool) -> void:
	if current_val == 7:
		current_val = 8
		eight_button.disabled = true
	else:
		reset_buttons()

func _on_nine_button_toggled(toggled_on: bool) -> void:
	if current_val == 8:
		current_val = 9
		nine_button.disabled = true
		is_completed = true
	else:
		reset_buttons()


func _on_finish_button_pressed() -> void:
	if is_completed:
		emit_signal("go_back")
		#TODO subtract from total ordering amount
	else:
		print("Not all of the buttons are pressed!")
	#for some reason reset buttons only works after called twice
	reset_buttons()
	reset_buttons()
