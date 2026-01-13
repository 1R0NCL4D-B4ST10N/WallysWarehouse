extends Node2D

var attack_interval = 2.5
#can attack any of these cameras. normally would do 1-7 rand
#but we gotta keep track of what can/cannot be attacked(how many popups on 1 camera?)
var can_attack = [1,2,3,4,5,6,7]
