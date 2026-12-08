class_name ItemDefinition
extends RefCounted

var id: int
var model_name: String
var texture_name: String
var mesh_count: int
var draw_distance: Array[float] = []
var flags: int

static func create_from_tokens(tokens: PackedStringArray) -> ItemDefinition:
	var item_definition: ItemDefinition = ItemDefinition.new()
	item_definition.id = tokens[0].to_int()
	item_definition.model_name = tokens[1].to_lower()
	item_definition.texture_name = tokens[2].to_lower()
	item_definition.mesh_count = tokens[3].to_int()
	item_definition.draw_distance.resize(item_definition.mesh_count)
	match tokens.size():
		# Type 1 (non-breakable objects)
		6:
			item_definition.draw_distance.set(0, tokens[4].to_float())
			item_definition.flags = tokens[5].to_int()
		# Type 2 (breakable objects)
		7:
			item_definition.draw_distance.set(0, tokens[4].to_float())
			item_definition.draw_distance.set(1, tokens[5].to_float())
			item_definition.flags = tokens[6].to_int()
		# Type 3 (complex breakable objects)
		8:
			item_definition.draw_distance.set(0, tokens[4].to_float())
			item_definition.draw_distance.set(1, tokens[5].to_float())
			item_definition.draw_distance.set(2, tokens[6].to_float())
			item_definition.flags = tokens[7].to_int()
		# TODO: Support Type 4 (non-breakable objects) from San Andreas
	return item_definition
