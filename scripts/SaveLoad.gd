extends Node

#this video by Mostly Mad Productions (https://www.youtube.com/watch?v=xG2GGniUa5o)
#was a massive help in getting this to work

const save_location = "res://SaveFile.tres"

var SaveFileData: SaveDataResource = SaveDataResource.new()

func _ready() -> void:
	_load()

func _save():
	ResourceSaver.save(SaveFileData, save_location)

func _load():
	if FileAccess.file_exists(save_location):
		SaveFileData = ResourceLoader.load(save_location).duplicate(true)
