extends CanvasGroup

@export var Room : RoomRoot

const EDITING_ALPHA = 0.7
const PLAYING_ALPHA = 0.3

var time := 0.0

#const LIGHT_SPREAD = 0.98

var sound_pitch_lerp_start := 1.0
var sound_pitch_lerp_end := 1.0
var sound_pitch_lerp_timer := 0.0

const PITCH_LERP_TIME = 0.5

const PITCH_MAX = 1.4
const PITCH_MIN = 0.6


func _physics_process(delta: float) -> void:
	if Room.paused:
		$MovePolygonSound.stream_paused = true
	
	sound_pitch_lerp_timer -= delta
	if sound_pitch_lerp_timer < 0:
		sound_pitch_lerp_timer += PITCH_LERP_TIME
		sound_pitch_lerp_start = sound_pitch_lerp_end
		sound_pitch_lerp_end = randf_range(PITCH_MIN, PITCH_MAX)
	
	$MovePolygonSound.pitch_scale = lerpf(sound_pitch_lerp_start, sound_pitch_lerp_end, 1 - (sound_pitch_lerp_timer / PITCH_LERP_TIME))
	
	
	var should_stop_move_sound := true
	for child in get_children():
		if not child is PolygonParent:
			continue
		
		var result : int = child.move_polygon(delta)
		if result == 1:

			should_stop_move_sound = false
	
	if should_stop_move_sound:
		$MovePolygonSound.stream_paused = true
	else:
		if $MovePolygonSound.stream_paused:
			$MovePolygonSound.stream_paused = false

func _process(delta: float) -> void:
	time += delta
	material.set_shader_parameter("time", time)
	if Room.is_editing:
		material.set_shader_parameter("alpha", EDITING_ALPHA)
	else:
		material.set_shader_parameter("alpha", PLAYING_ALPHA)
