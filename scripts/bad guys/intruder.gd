extends Node2D

@onready var attack_interval = $IntruderTimer

var can_move = [2,5,6,0] #can move through right side including at office
var starting_pos = 6
