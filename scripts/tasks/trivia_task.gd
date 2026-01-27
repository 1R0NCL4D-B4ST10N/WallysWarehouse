extends Node2D

signal go_back

@onready var correct_choice = $Buttons/CorrectChoice
@onready var second_choice = $Buttons/SecondChoice
@onready var third_choice = $Buttons/ThirdChoice
@onready var fourth_choice = $Buttons/FourthChoice
@onready var question_label = $Question

var questions_list = ["What camera does 'the bird' start on?", "Who is the purple guy in the warehouse?", "What is the dragon's name?", "What is the Intruder's starting camera?", "What is the name of the walrus?", "What kind of bird is 'the bird'?", "How many heads does Tiamat have?"]
var options_list = [["W2","W4","J1", "W1"], ["The Intruder", "Obviously William", "Some Guy", "Evil Dude"], ["Tiamat", "Smaug", "Mushu", "Hookfang"],["W4", "W2", "J1", "W3"],["Wally", "William", "Willy", "John"],["Penguin", "Parrot", "Eagle", "Shoebill"],["5", "6", "7", "4"]]
var wally_questions = ["Is Wally a cheater?", "Who is the best of the cast?", "Do you like my warehouse?"]
var wally_options = [["No", "Yes", "Yeah", "Yup"], ["Wally (i agree)", "The Bird (yawn)", "The Intruder (gross)", "Tiamat (too scary)"], ["Yes!!", "Uh..","Maybe?", "No..."]]
var buttons = []
var options = []

var choice = -1

var first_swap = -1
var second_swap = -1

var first_pos = -1
var second_pos = -1

var first_button = -1
var second_button = -1

var is_completed = false
var is_wally = false

func _ready():
	randomize_question()


#assumes that questions and options are in same positions in list
#and that the correct option is always in the first spot

func randomize_question():
	
	if (!is_wally):
		choice = randi_range(0,questions_list.size()-1)
		question_label.text = "Question: " + questions_list.get(choice)
		options = options_list.get(choice)
	else:
		choice = randi_range(0,wally_questions.size()-1)
		question_label.text = "Question: " + wally_questions.get(choice)
		options = wally_options.get(choice)
	
	#options assigned to buttons

	correct_choice.text = options.get(0)
	second_choice.text = options.get(1)
	third_choice.text = options.get(2)
	fourth_choice.text = options.get(3)
	
	#randomize positions of buttons
	
	buttons.append(correct_choice)
	buttons.append(second_choice)
	buttons.append(third_choice)
	buttons.append(fourth_choice)
	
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


func _on_back_button_pressed() -> void:
	emit_signal("go_back")
	correct_choice.disabled = false
	second_choice.disabled = false
	third_choice.disabled = false
	fourth_choice.disabled = false
	is_completed = false


func _on_correct_choice_pressed() -> void:
	print("RIGHT!")
	is_completed = true
	disableAll()

func _on_second_choice_pressed() -> void:
	failure()


func _on_third_choice_pressed() -> void:
	failure()


func _on_fourth_choice_pressed() -> void:
	failure()

func failure():
	print("WRONG!")
	disableAll()

func disableAll():
	correct_choice.disabled = true
	second_choice.disabled = true
	third_choice.disabled = true
	fourth_choice.disabled = true


func _on_finish_button_pressed() -> void:
	if (is_completed):
		emit_signal("go_back")
		correct_choice.disabled = false
		second_choice.disabled = false
		third_choice.disabled = false
		fourth_choice.disabled = false
		is_completed = false


func wally_mode() -> void:
	is_wally = true
	randomize_question()
