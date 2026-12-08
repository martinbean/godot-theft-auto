class_name Map
extends Node3D

signal parsing_started
signal parsing_ended

signal drawing_started
signal drawing_ended

const ROOT_PATH: String = "res://data/gta3"

## Relative path to main .DAT file for map.
const DAT_PATH: String = "data/gta3.dat"

var dat_file: FileAccess

var unhandled_sections: Array[String] = []

var item_definitions: Dictionary[int, ItemDefinition] = {}
var item_instances: Array[ItemInstance] = []
var map_zones: Array[MapZone] = []

func _ready() -> void:
	parse_dat_file(ROOT_PATH.path_join(DAT_PATH))
	draw()

func parse_dat_file(path: String) -> void:
	parsing_started.emit()
	dat_file = FileAccess.open(path, FileAccess.READ)
	assert(dat_file != null, "Opening file [%s] failed: %s" % [path, error_string(FileAccess.get_open_error())])
	var unhandled_tokens: Array[String] = []
	while not dat_file.eof_reached():
		var line: String = dat_file.get_line().strip_edges()
		if line.begins_with("#") or line.is_empty():
			continue
		var tokens: PackedStringArray = line.split(" ")
		var first_token: String = tokens[0].to_upper()
		match first_token:
			"IDE", "IPL", "MAPZONE":
				parse_item_substance_file(normalize_path(tokens[1]))
			"SPLASH":
				# Intentionally unhandled for now
				pass
			_:
				if not unhandled_tokens.has(first_token):
					push_warning("Unhandled token [%s] in .DAT file [%s]" % [first_token, path])
					unhandled_tokens.append(first_token)
	dat_file.close()
	parsing_ended.emit()

## Parses a .IDE/.IPL/.ZON file.
func parse_item_substance_file(path: String) -> void:
	var ide_file: FileAccess = FileAccess.open(path, FileAccess.READ)
	assert(ide_file != null, "Could not open file [%s]: %s" % [path, error_string(FileAccess.get_open_error())])
	var current_section: String = ""
	while not ide_file.eof_reached():
		var line: String = ide_file.get_line().strip_edges()
		if line.begins_with("#") or line.is_empty():
			continue
		var tokens: PackedStringArray = line.split(" ")
		if tokens.size() == 1:
			current_section = tokens[0].to_lower()
			continue
		match current_section:
			"cull":
				pass
			"inst":
				item_instances.append(ItemInstance.create_from_tokens(tokens))
			"objs":
				var item_definition: ItemDefinition = ItemDefinition.create_from_tokens(tokens)
				item_definitions.set(item_definition.id, item_definition)
			"zone":
				map_zones.append(MapZone.create_from_tokens(tokens))
			_:
				if not unhandled_sections.has(current_section):
					push_warning("Unhandled section [%s]" % current_section)
					unhandled_sections.append(current_section)
	ide_file.close()

## Normalizes a file path to have consistent directory separators and casing.
func normalize_path(path: String) -> String:
	return ROOT_PATH.path_join(path.replace("\\", "/")).to_lower().simplify_path()

func draw() -> void:
	drawing_started.emit()
	for item_instance in item_instances:
		var box: CSGBox3D = CSGBox3D.new()
		var scale: float = 20.0
		box.position = item_instance.position
		box.scale = Vector3(scale, scale, scale)
		box.quaternion = item_instance.rotation
		add_child(box)
	drawing_ended.emit()
