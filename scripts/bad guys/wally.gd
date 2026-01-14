extends Node2D

@onready var attack_interval = $WallyTimer

var can_move = [1,2,3,4,5,6,7,0] #can move throughout the warehouse normally
var can_teleport = [1,2,3,5] #optional areas that he can teleport to
var starting_pos = 7
