extends Node


var file_path := "user://data.cfg"

var file : ConfigFile

func _ready() -> void:
	file = ConfigFile.new()
	
	
	var master_volume : float = get_saved_value("volume_master", 0)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), master_volume)
	
	var sfx_volume : float = get_saved_value("volume_sfx", 0)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("sfx"), sfx_volume)
	
	var polygon_volume : float = get_saved_value("volume_polygon", 0)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("polygon_sfx"), polygon_volume)

func delete_data() -> void:
	DirAccess.remove_absolute(file_path)
	_ready()

func get_saved_value(key: String, default: Variant) -> Variant:
	var is_ok := file.load(file_path) == OK
	
	if is_ok:
		return file.get_value("info", key, default)
	return default

func save_value(key: String, value: Variant) -> void:
	file.set_value("info", key, value)
	file.save(file_path)
