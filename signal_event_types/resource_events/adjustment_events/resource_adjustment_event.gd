extends ResourceEvent

class_name ResourceAdjustmentEvent

@export
var amount_adjusted: int
@export
var old_available_amount: int
@export
var new_available_amount: int
@export
var amount_overflowed: int

static func from(parent: ResourceEvent) -> ResourceAdjustmentEvent:
	var new_event = ResourceAdjustmentEvent.new()
	new_event.event_type = parent.event_type
	new_event.resource_snapshot = parent.resource_snapshot
	return new_event

func _to_string() -> String:
	var parent_string: String = super._to_string()
	var parent_JSON: Dictionary = JSON.parse_string(parent_string)
	parent_JSON["amount_adjusted"] = amount_adjusted
	parent_JSON["old_amount_available"] = old_available_amount
	parent_JSON["new_amount_available"] = new_available_amount
	parent_JSON["amount_overflowed"] = amount_overflowed
	return JSON.stringify(parent_JSON, "\t")
