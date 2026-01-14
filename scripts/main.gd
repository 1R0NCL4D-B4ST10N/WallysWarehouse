extends Node2D

@onready var cam_array = [$Office/OfficeView, $Pantry/PantryCam, $Bathroom/BathCam,
						$Warehouse1/Ware1Cam, $Warehouse2/Ware2Cam, $Warehouse3/Ware3Cam,
						$Warehouse4/Ware4Cam,$Closet/ClosetCam,$Generator/GenView]



func handle_cams(switch_index):
	var chosen = cam_array.get(switch_index)
	chosen.make_current()
