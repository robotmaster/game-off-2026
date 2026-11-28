extends Node

const SOUND = preload("res://sounds/ui_select.wav")

const DB = -8

const PITCH_MIN = 0.7
const PITCH_MAX = 0.8

var audio_stream_player : AudioStreamPlayer

func _ready() -> void:
	audio_stream_player = AudioStreamPlayer.new()
	audio_stream_player.bus = "sfx"
	audio_stream_player.stream = SOUND
	audio_stream_player.volume_db = DB
	get_node("/root").add_child.call_deferred(audio_stream_player)

func play() -> void:
	audio_stream_player.pitch_scale = randf_range(PITCH_MIN, PITCH_MAX)
	audio_stream_player.play()
