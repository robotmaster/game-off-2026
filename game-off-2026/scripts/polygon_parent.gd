extends Node2D
class_name PolygonParent

@export var Room : RoomRoot

@export_group("Dont Touch")
@export var color : Color

const POLYGON_MOVE_SPEED = 170
const POLYGON_ROTATION_SPEED = 1.9
const POLYGON_SCALE_SPEED_MULT = 2.4

const SLOW_MOVE_MULT = 0.25

func move_polygon(delta: float) -> int:
	_center_polygon_on_centroid()
	if self != Room.get_current_polygon_editing():
		return 0
	if Room.paused:
		return 0
	if VisualTools.transitioning:
		return 0
	if Room.allowed_polygon_transforms[Room.transform_editing_index]["transform"] == Room.PolygonTransforms.Translate:
		
		var movement_vector := Input.get_vector("left", "right", "up", "down")
		
		if movement_vector:
			if Input.is_action_pressed("move_slow"):
				global_position += movement_vector * delta * POLYGON_MOVE_SPEED * SLOW_MOVE_MULT
				return 2
			else:
				global_position += movement_vector * delta * POLYGON_MOVE_SPEED
				return 1
	return 0
	_center_polygon_on_centroid()

func _center_polygon_on_centroid() -> void:
	var centroid := get_centroid()
	var position_difference := global_position - centroid
	
	for polygon in Room.get_children_polygons(self):
		
		var global_translate := PolygonTools.translate_polygon(polygon.global_transform * polygon.polygon, position_difference)
		polygon.polygon = polygon.global_transform.affine_inverse() * global_translate
	
	
	global_position = centroid

func get_centroid() -> Vector2:
	var all_children_polygons : Array[PackedVector2Array] = []
	for polygon in Room.get_children_polygons(self):
		all_children_polygons.append(polygon.global_transform * polygon.polygon)
	return PolygonTools.get_polygon_centroid(all_children_polygons)
	#return Vector2(-100, 100)
