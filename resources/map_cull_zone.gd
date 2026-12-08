## [url]https://gtamods.com/wiki/CULL[/url]
class_name MapCullZone
extends RefCounted

## [url]https://gtamods.com/wiki/CULL#Attributes[/url]
enum Attribute {}

var center: Vector3
var corner_1: Vector3
var corner_2: Vector3
var flags: int
var wanted_level_drop: int

static func create_from_tokens(tokens: PackedStringArray) -> MapCullZone:
	var map_cull_zone: MapCullZone = MapCullZone.new()
	map_cull_zone.center = Vector3(tokens[0].to_float(), tokens[1].to_float(), tokens[2].to_float())
	map_cull_zone.corner_1 = Vector3(tokens[3].to_float(), tokens[4].to_float(), tokens[5].to_float())
	map_cull_zone.corner_2 = Vector3(tokens[8].to_float(), tokens[7].to_float(), tokens[8].to_float())
	map_cull_zone.flags = tokens[9].to_int()
	map_cull_zone.wanted_level_drop = tokens[10].to_int()
	return map_cull_zone
