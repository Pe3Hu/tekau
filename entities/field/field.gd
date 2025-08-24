class_name Field
extends MarginContainer


@export var workspace: Workspace
@onready var card_drop_area_right: Area2D = $CardDropAreaRight
@onready var card_drop_area_left: Area2D = $CardDropAreaLeft
@onready var cards_holder: HBoxContainer = $CardsHolder



func _ready():
	$Label.text = name.substr(5)
	
	#for child in cards_holder.get_children():
		#var card := child as Card
		#card.home_field = self
	
func add_card(card_: Card) -> void:
	cards_holder.add_child(card_)
	card_.home_field = self
	
func return_card_starting_position(card: Card):
	card.reparent(cards_holder)
	cards_holder.move_child(card, card.index)
	
func set_new_card(card_: Card):
	card_reposition(card_)
	card_.home_field = self
	
func card_reposition(card_: Card):
	var field_areas = card_.drop_point_detector.get_overlapping_areas()
	var cards_areas = card_.card_detector.get_overlapping_areas()
	var index: int = 0
	
	if cards_areas.is_empty():
		#print(field_areas.has(card_drop_area_left))
		if field_areas.has(card_drop_area_right):
			index = cards_holder.get_children().size()
	elif cards_areas.size() == 1:
		if field_areas.has(card_drop_area_left):
			index = cards_areas[0].get_parent().get_index()
		else:
			index = cards_areas[0].get_parent().get_index() + 1
	else:
		index = cards_areas[0].get_parent().get_index()
		if index > cards_areas[1].get_parent().get_index():
			index = cards_areas[1].get_parent().get_index()
		
		index += 1

	card_.reparent(cards_holder)
	cards_holder.move_child(card_, index)
	
func shuffle() -> void:
	var cards = []
	
	while cards_holder.get_child_count() > 0:
		var card = cards_holder.get_child(0)
		cards.append(card)
		cards_holder.remove_child(card)
	
	cards.shuffle()
	
	for card in cards:
		cards_holder.add_child(card)
	
func pass_card(card_: Card, new_field_: Field) -> void:
	card_.reparent(new_field_.cards_holder)
	card_.home_field = new_field_
	
func clear() -> void:
	var next_field_name = "%Field"
	
	match $Label.text:
		"Hand":
			next_field_name += "Discard"
		"Active":
			next_field_name += "Discard"
		"Draw":
			next_field_name += "Discard"
		"Discard":
			next_field_name += "Draw"
	
	var next_field = workspace.get_node(next_field_name)
	
	while cards_holder.get_child_count() > 0:
		var card = cards_holder.get_child(0)
		pass_card(card, next_field)
	
func set_monitorable(flag_: bool) -> void:
	card_drop_area_left.monitorable = flag_
	card_drop_area_right.monitorable = flag_
