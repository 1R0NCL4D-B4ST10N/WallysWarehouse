extends Node2D

@onready var attack_interval = $IntruderTimer

var can_move = [1,2,3,4,5,6,7,0] #can move all throughout warehouse
var starting_pos = 6
