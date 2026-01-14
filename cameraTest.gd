extends Node2D

@export var cameras : Array[Camera2D]=[]

var current_index = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		if $Camera2D.is_current():
			$Camera2D2.make_current()
		else:
			$Camera2D.make_current()
