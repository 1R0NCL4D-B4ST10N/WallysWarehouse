extends Node2D

#youtube videoby jmbiv (https://www.youtube.com/watch?v=qRPI_c9qI1o)
#was a massive help to this typing game's creation

signal go_back

@onready var sequence_label = $Sequence
@onready var remaining_count = $RemainingCount
var alphabet = ["A","B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L",
"M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"]
var wally_sequence = ["ILOVEWALLY","ABCDEFGHIJKLMNOPQRSTUVWXYZ","ODOVAINOPHOBIA","HIPPOPOTOMONSTROSESQUIPPEDALIOPHOBIA"]
var sequence_size = -1
var choice = -1
var sequence = ""
var keys_to_press = []
var current_letter_index = 0
var letter_count = -1
var is_completed = false

func _ready() -> void:
	randomize_sequence()
	

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and not event.is_pressed() and !is_completed:
		var typed_event = event as InputEventKey
		var key_typed = PackedByteArray([typed_event.keycode]).get_string_from_ascii()
		if key_typed == keys_to_press.get(current_letter_index):
			print("Success!")
			current_letter_index += 1
			letter_count -= 1
			remaining_count.text = "Letters Remaining: " + str(letter_count)
			if current_letter_index == keys_to_press.size():
				is_completed = true
				current_letter_index = 0
				print("You won!")
		else:
			current_letter_index = 0
			letter_count = keys_to_press.size()
			remaining_count.text = "Letters Remaining: " + str(letter_count)
			print("Failed by pressing " + key_typed)
		
func randomize_sequence():
	is_completed = false
	sequence = ""
	sequence_size = randi_range(4,7)
	while sequence_size != 0:
		choice = randi_range(0,25)
		sequence += alphabet.get(choice)
		sequence_size -= 1
	sequence_label.text = sequence
	sequence.to_lower()
	keys_to_press = sequence.split()
	letter_count = keys_to_press.size()
	remaining_count.text = "Letters Remaining: " + str(letter_count)

func randomize_wally_typing():
	choice = randi_range(0,3)
	sequence = wally_sequence.get(choice)
	sequence_label.text = sequence
	sequence.to_lower()
	keys_to_press = sequence.split()
	letter_count = keys_to_press.size()
	remaining_count.text = "Letters Remaining: " + str(letter_count)

func _on_back_button_pressed() -> void:
	emit_signal("go_back")
	is_completed = false


func _on_finish_button_pressed() -> void:
	if (is_completed):
		emit_signal("go_back")
		is_completed = false


func wally_mode() -> void:
	randomize_wally_typing()
