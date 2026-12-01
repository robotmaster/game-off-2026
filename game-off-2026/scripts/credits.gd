extends Node2D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		back()

func back() -> void:
	UiSound.play()
	queue_free()
