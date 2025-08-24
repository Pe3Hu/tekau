class_name Workspace
extends CanvasLayer


@onready var card_scene = preload("res://entities/card/card.tscn")

@onready var field_hand: Field = $Fields/FieldHand
@onready var field_active: Field = $Fields/FieldActive
@onready var field_draw: Field = $Fields/FieldDraw
@onready var field_discrad: Field = $Fields/FieldDiscard

@onready var button_endturn: Button = $Buttons/ButtonEndturn


var hand_size = 3


func _ready() -> void:
	field_draw.set_monitorable(false)
	field_discrad.set_monitorable(false)
	var width = ProjectSettings.get_setting("display/window/size/viewport_width")
	var height = ProjectSettings.get_setting("display/window/size/viewport_height")
	#var center = Vector2(width / 2, height / 2)
	var gap_button = 24
	
	for field in %Fields.get_children():
		var gap_field = min(field.size.x, field.size.y) / 5
		field.position = Vector2(width / 2 - field.size.x / 2, height / 2 - field.size.y / 2) 
		
		match field.name.substr(5):
			"Discard":
				field.position.x += field.size.x / 2 + gap_field
			"Draw":
				field.position.x -= field.size.x / 2 + gap_field
			"Active":
				field.position.y -= field.size.y + gap_field
			"Hand":
				field.position.y += field.size.y + gap_field
				
				button_endturn.position = Vector2(width, height) - button_endturn.size - Vector2.ONE * gap_button
				#button_endturn.position = field.position + field.size / 2 - button_endturn.size / 2
				#button_endturn.position.x += field.size.x / 2 + button_endturn.size.x / 2 + gap_button
	
	init_cards()
	fill_hand()
	
func init_cards() -> void:
	var n = 6
	
	for _i in n:
		var card = card_scene.instantiate()
		card.name = "Card " +  str(_i)
		field_draw.add_card(card)
	
	field_draw.shuffle()
	
func fill_hand() -> void:
	if hand_size > field_draw.cards_holder.get_child_count():
		field_discrad.clear()
		pass
	
	for _i in hand_size:
		var card = field_draw.cards_holder.get_child(0)
		field_draw.pass_card(card, field_hand)
	
func _on_button_endturn_pressed() -> void:
	field_hand.clear()
	field_active.clear()
	fill_hand()
	button_endturn.button_pressed = false
