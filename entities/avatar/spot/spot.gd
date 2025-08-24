class_name Spot
extends Node2D


@export_enum("HR", "MR", "LR", "LL", "ML", "HL") var orientation = "HL":
	set(value_):
		orientation = value_
		
		update_armors()
	get:
		return orientation
@export_range(30, 50, 1) var l = 30:
	set(value_):
		l = value_
		
		update_health_vertexs()
	get:
		return l


var orientations = ["HR", "MR", "LR", "LL", "ML", "HL"]
var orientations_labels = {
	"HR": [3, 5, 1],
	"MR": [4, 0, 2],
	"LR": [5, 1, 3],
	"LL": [0, 2, 4],
	"ML": [1, 3, 5],
	"HL": [2, 4, 0]
}
var orientations_polygons = {
	"ML": [["SW", "NW"], ["N", "NO"], ["SO", "S"]],
	"HL": [["N", "NW"], ["SO", "NO"], ["SW", "S"]],
	"HR": [["N", "NO"], ["SO", "S"], ["SW", "NW"]],
	"MR": [["SO", "NO"], ["SW", "S"], ["N", "NW"]],
	"LR": [["SO", "S"], ["SW", "NW"], ["N", "NO"]],
	"LL": [["SW", "S"], ["N", "NW"], ["SO", "NO"]]
}


func update_health_vertexs() -> void:
	var vertexs = []
	
	for _i in 6:
		var vertex = Vector2.from_angle(PI * 2 / 6 * _i) * l
		vertexs.append(vertex)
	
	%HealthPolygon.polygon = vertexs
	
func update_armors() -> void:
	for _i in orientations_labels[orientation]:
		var anchor = Vector2.from_angle(PI * 2 / 6 * _i) * l * 1.5
		var index = orientations_labels[orientation].find(_i)
		var label = get_node("Labels/ArmorLabels/LabelArmor" + str(index))
		label.position = anchor
		
	for windroses in orientations_polygons[orientation]:
		var index = orientations_polygons[orientation].find(windroses)
		var s = 1 - float(index) / 3 / 2
		
		for windrose in windroses:
			var polygon = get_node("PolygonArmors/PolygonArmor" + windrose)
			polygon.color = Color.from_hsv(polygon.color.h, s, polygon.color.v)
	
	var index = orientations_labels[orientation][1]
	var anchor = Vector2.from_angle(PI * 2 / 6 * index) * l
	%LabelThreatCurrent.position = anchor * 2.5
	%LabelThreatNext.position = anchor * 3.5
	%LabelReaction.position = anchor * -2.5
	
	
func next_orientation() -> void:
	var index = orientations.find(orientation)
	index = (index + 1) % orientations.size()
	orientation = orientations[index]


func _input(event) -> void:
	if event is InputEventKey:
		match event.keycode:
			KEY_SPACE:
				if event.is_pressed() && !event.is_echo():
					next_orientation()
