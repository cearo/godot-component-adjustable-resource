extends Node

func _ready() -> void:
	const EVENT_TYPES: EventTypes.TYPE = EventTypes.TYPE
	print("****** Event Type Test ******")
	print("****** Event Type To String Test ******")
	const CONTROL_CURRENT_STATE_STR: String = "CURRENT_RESOURCE_STATE"
	var CURRENT_STATE_STR: String = EventTypes.get_string(EVENT_TYPES.CURRENT_RESOURCE_STATE)
	print("Enum Test: " + CURRENT_STATE_STR)
	assert(CONTROL_CURRENT_STATE_STR == CURRENT_STATE_STR)
	print("****** Event Type From String Test ******")
	var FROM_STRING_ENUM: EventTypes.TYPE = EventTypes.from_string(CURRENT_STATE_STR)
	assert(FROM_STRING_ENUM == EVENT_TYPES.CURRENT_RESOURCE_STATE)
	print("****** Event Type From String Failure - NONE Test ******")
	var NONE_RESULT_STR: String = "THIS WILL RESULT IN NONE"
	assert(EventTypes.from_string(NONE_RESULT_STR) == EVENT_TYPES.NONE)
