extends Node2D

@onready var attack_interval = $BirdTimer

var can_move = [1,3,4,0] #can move through left side including at office
var starting_pos = 4
