class_name Avatar
extends MarginContainer


var l = 150

var orientations = ["HR", "MR", "LR", "LL", "ML", "HL"]

func _ready() -> void:
	init_spots()
	
func init_spots() -> void:
	%Spots.position = custom_minimum_size / 2
	
	for orientation in orientations:
		var spot = get_node("Spots/Spot" + orientation)
		var index = orientations.find(orientation)
		var vertex = Vector2.from_angle(PI * 2 / 6 * (index - 1)) * l
		spot.position = vertex
		spot.orientation = orientation
