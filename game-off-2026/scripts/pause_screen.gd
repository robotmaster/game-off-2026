extends Node2D

const LEVEL_SELECT = preload("res://scenes/level_select.tscn")
#const MAIN_MENU = preload("res://scenes/level_select.tscn")

const OPTIONS_MENU = preload("res://scenes/options.tscn")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		unpause()

func unpause() -> void:
	UiSound.play()
	queue_free()
	get_node("..").paused = false

func go_to_level_select() -> void:
	UiSound.play()
	get_tree().change_scene_to_packed(LEVEL_SELECT)

func go_to_options() -> void:
	UiSound.play()
	add_child(OPTIONS_MENU.instantiate())

func go_to_main_menu() -> void:
	UiSound.play()
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
