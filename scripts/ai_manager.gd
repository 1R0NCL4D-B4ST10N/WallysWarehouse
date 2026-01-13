extends Node

var night_index = null	#when selecting the night, it will update this index
var wally_ai = 0
var bird_ai = 0
var intruder_ai = 0
var wizard_ai = 0
var tiamat_ai = 0

func setup_ai(night_index):
	if (night_index == 1):
		bird_ai = 7
		intruder_ai = 7
	elif (night_index == 2):
		bird_ai = 8
		intruder_ai = 8
		wizard_ai = 5
	elif (night_index == 3):
		bird_ai = 10
		intruder_ai = 10
		wizard_ai = 8
		tiamat_ai = 6
	elif (night_index == 4):
		bird_ai = 12
		intruder_ai = 12
		wally_ai = 5
		wizard_ai = 9
		tiamat_ai = 8
	elif (night_index == 5):
		bird_ai = 14
		intruder_ai = 14
		wally_ai = 7
		wizard_ai = 12
		tiamat_ai = 10
	elif (night_index == 6):
		bird_ai = 16
		intruder_ai = 16
		wally_ai = 10
		wizard_ai = 15
		tiamat_ai = 12
	else:
		#TODO we would need something that gets the ai and instantiates it here for custom
		#bird_ai = 16
		#intruder_ai = 16
		#wally_ai = 10
		#wizard_ai = 15
		#tiamat_ai = 12
		pass
	
