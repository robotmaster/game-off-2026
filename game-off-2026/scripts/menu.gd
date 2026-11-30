extends Node2D

const OPTIONS_SCENE = preload("res://scenes/options.tscn")

func on_play_pressed() -> void:
	UiSound.play()
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")

func on_option_pressed() -> void:
	UiSound.play()
	add_child(OPTIONS_SCENE.instantiate())
