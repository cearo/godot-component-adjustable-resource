extends Resource

class_name EventTypes

enum TYPE {
	CURRENT_RESOURCE_STATE,
	RESOURCE_EXPENDED, 
	RESOURCE_REFUNDED, 
	RESOURCE_RESET,
	NONE = -1 # Used only for the from_string fail state
}

static func get_string(event_type: TYPE) -> String:
	var enum_keys = TYPE.keys()
	return enum_keys[event_type]

static func from_string(string: String) -> EventTypes.TYPE:
	var enum_keys = TYPE.keys()
	for event_type in range(enum_keys.size()):
		if enum_keys[event_type] == string:
			return event_type
	return TYPE.NONE # No matches found
