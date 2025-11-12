extends Resource

class_name ResourceEvent

@export 
var event_type: EventTypes.TYPE
@export
var resource_snapshot: Dictionary

func _to_string() -> String:
	return JSON.stringify({
		"event_type" : EventTypes.get_string(event_type),
		"resource_snapshot" : resource_snapshot
	}, "\t")
	
func to_json() -> Dictionary:
	return JSON.parse_string(self._to_string())

func print_event() -> void:
	print("\n*** BEGIN EVENT ***\n" + self._to_string() + "\n*** END EVENT ***\n")

static func from(parent: ResourceEvent) -> ResourceEvent:
	var new_event = ResourceEvent.new()
	new_event.event_type = parent.event_type
	new_event.resource_snapshot = parent.resource_snapshot
	return new_event
