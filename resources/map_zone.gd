class_name MapZone
extends RefCounted

var name: String
var type: int
var point_1: Vector3
var point_2: Vector3
var level: int

static func create_from_tokens(tokens: PackedStringArray) -> MapZone:
	assert(tokens.size() == 9, "Expected 9 tokens. Got %d." % tokens.size())
	var map_zone: MapZone = MapZone.new()
	map_zone.name = tokens[0]
	map_zone.type = tokens[1].to_int()
	map_zone.point_1 = Vector3(tokens[2].to_float(), tokens[3].to_float(), tokens[4].to_float())
	map_zone.point_2 = Vector3(tokens[5].to_float(), tokens[6].to_float(), tokens[7].to_float())
	map_zone.level = tokens[8].to_int()
	return map_zone
