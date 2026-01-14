extends Control

signal switchCameras(int)
@onready var rec_color_rect = $ColorRect
var switch_index = 1		#this is the starting cam, but will save where player left off

#animates the recording thingie in the top right

func _on_rec_anim_timer_timeout():
	if (rec_color_rect.is_visible_in_tree()):
		rec_color_rect.visible = false
	else:
		rec_color_rect.visible = true

#these functions have val assigned to them so switching cams might be easier

func _on_cafe_button_pressed():
	switch_index = 0
	switchCameras.emit(switch_index)
	
func _on_closet_button_pressed():
	switch_index = 1
	switchCameras.emit(switch_index)
	
func _on_bath_button_pressed():
	switch_index = 2
	switchCameras.emit(switch_index)

func _on_ware_first_button_pressed():
	switch_index = 3
	switchCameras.emit(switch_index)

func _on_ware_second_button_pressed():
	switch_index = 4
	switchCameras.emit(switch_index)

func _on_ware_third_button_pressed():
	switch_index = 5
	switchCameras.emit(switch_index)

func _on_ware_fourth_button_pressed():
	switch_index = 6
	switchCameras.emit(switch_index)
	

#take player back to the office
func _on_cam_off_button_pressed():
	print("Taking player to office!")
