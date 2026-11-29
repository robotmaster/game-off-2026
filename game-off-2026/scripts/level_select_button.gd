extends MarginContainer

const LEVEL_START_SCENE = preload("res://scenes/level_start.tscn")

var level_number := 0

func _on_button_pressed() -> void:
	
	UiSound.play()
	LevelManager.room_number = level_number
	get_tree().change_scene_to_packed(LEVEL_START_SCENE)
