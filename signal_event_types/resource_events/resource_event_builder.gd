extends Node

class_name ResourceEventBuilder

var _resource_event: ResourceEvent

func _init() -> void:
	_resource_event = ResourceEvent.new()

func add_event_type(event_type: EventTypes.TYPE) -> ResourceEventBuilder:
	_resource_event.event_type = event_type
	return self

func add_resource_snapshot(resource_data: Dictionary) -> ResourceEventBuilder:
	_resource_event.resource_snapshot = resource_data
	return self

static func copy_from(event_builder: ResourceEventBuilder) -> ResourceEventBuilder:
	var new_builder = ResourceEventBuilder.new()
	new_builder.add_event_type(event_builder._resource_event.event_type) \
	.add_resource_snapshot(event_builder._resource_event.resource_snapshot)
	return new_builder

static func build_current_resource_state_event(resource_data: AdjustableResourceData) -> ResourceEvent:
	var resource_event: ResourceEvent = ResourceEvent.new()
	resource_event.event_type = EventTypes.TYPE.CURRENT_RESOURCE_STATE
	resource_event.resource_snapshot = resource_data._to_JSON()
	return resource_event
	
static func build_event(event_type: EventTypes.TYPE, resource_data: AdjustableResourceData) -> ResourceEvent:
	var resource_event: ResourceEvent = ResourceEvent.new()
	resource_event.event_type = event_type
	resource_event.resource_snapshot = resource_data._to_JSON()
	return resource_event
	
func build() -> ResourceEvent:
	return _resource_event
