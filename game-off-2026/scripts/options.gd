extends Node2D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		back()

func _ready() -> void:
	%MasterSlider.value = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Master"))
	%SfxSlider.value =  AudioServer.get_bus_volume_db(AudioServer.get_bus_index("sfx"))
	%PolygonSlider.value = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("polygon_sfx"))

func back() -> void:
	FileSave.save_value("volume_master", %MasterSlider.value)
	FileSave.save_value("volume_sfx", %SfxSlider.value)
	FileSave.save_value("volume_polygon", %PolygonSlider.value)
	UiSound.play()
	queue_free()

func master_slider_changed(value: float) -> void:
	if value < -38:
		value = -9999
		%MasterSlider.value = value
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), value)

func sfx_slider_changed(value: float) -> void:
	if value < -38:
		value = -9999
		%SfxSlider.value = value
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("sfx"), value)

func polygon_slider_changed(value: float) -> void:
	if value < -38:
		value = -9999
		%PolygonSlider.value = value
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("polygon_sfx"), value)
