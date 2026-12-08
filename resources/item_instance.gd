class_name ItemInstance
extends RefCounted

var id: int
var model_name: String
var interior: float
var position: Vector3
var scale: Vector3
var rotation: Quaternion
var flags: int
var lod: int

static func create_from_tokens(tokens: PackedStringArray) -> ItemInstance:
	var item_instance: ItemInstance = ItemInstance.new()
	item_instance.id = tokens[0].to_int()
	item_instance.model_name = tokens[1].to_lower()
	match tokens.size():
		# GTA III/Vice City
		12:
			item_instance.position = gta_to_godot_position(Vector3(tokens[2].to_float(), tokens[3].to_float(), tokens[4].to_float()))
			item_instance.scale = gta_to_godot_scale(Vector3(tokens[5].to_float(), tokens[6].to_float(), tokens[7].to_float()))
			item_instance.rotation = gta_to_godot_rotation(Quaternion(tokens[8].to_float(), tokens[9].to_float(), tokens[10].to_float(), tokens[11].to_float()))
		# Vice City
		13:
			item_instance.interior = tokens[2].to_float()
			item_instance.position = gta_to_godot_position(Vector3(tokens[3].to_float(), tokens[4].to_float(), tokens[5].to_float()))
			item_instance.scale = gta_to_godot_scale(Vector3(tokens[6].to_float(), tokens[7].to_float(), tokens[8].to_float()))
			item_instance.rotation = gta_to_godot_rotation(Quaternion(tokens[9].to_float(), tokens[10].to_float(), tokens[11].to_float(), tokens[12].to_float()))
		# San Andreas
		11:
			item_instance.flags = tokens[2].to_int()
			# TODO: Set item_instance.interior to first byte of item_instance.flags
			item_instance.position = gta_to_godot_position(Vector3(tokens[3].to_float(), tokens[4].to_float(), tokens[5].to_float()))
			item_instance.rotation = gta_to_godot_rotation(Quaternion(tokens[6].to_float(), tokens[7].to_float(), tokens[8].to_float(), tokens[9].to_float()))
			item_instance.lod = tokens[10].to_int()
	return item_instance

static func gta_to_godot_position(gta_position: Vector3) -> Vector3:
	return Vector3(gta_position.x, gta_position.z, -gta_position.y)

static func gta_to_godot_scale(gta_scale: Vector3) -> Vector3:
	return Vector3(gta_scale.x, gta_scale.z, gta_scale.y)

static func gta_to_godot_rotation(gta_rotation: Quaternion) -> Quaternion:
	return Quaternion(gta_rotation.x, gta_rotation.z, -gta_rotation.y, gta_rotation.w)
