extends Node2D

@onready var attack_interval = $WallyTimer

var can_move = [1,2,3,4,5,6,7,0] #can move through both sides and across cafe/bath including at office
var starting_pos = 7
