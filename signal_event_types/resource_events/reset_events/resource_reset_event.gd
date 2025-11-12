extends ResourceEvent

class_name ResourceResetEvent

@export
var old_resource_snapshot: JSON

func _to_string() -> String:
	var parent_string: String = super._to_string()
	var parent_JSON: Dictionary = JSON.parse_string(parent_string)
	parent_JSON["old_resource_snapshot"] = old_resource_snapshot
	return JSON.stringify(parent_JSON, "\t")
