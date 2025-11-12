extends ResourceEventBuilder

class_name ResetEventBuilder

func _init() -> void:
	_resource_event = ResourceResetEvent.new()

static func copy_from(event_builder: ResourceEventBuilder) -> ResetEventBuilder:
	var new_builder = ResetEventBuilder.new()
	var copy_from_event: ResourceEvent = event_builder._resource_event
	new_builder.add_event_type(copy_from_event.event_type) \
	.add_resource_snapshot(copy_from_event.resource_snapshot)
	return new_builder

func add_old_resource_snapshot(snapshot: JSON) -> ResetEventBuilder:
	_resource_event.old_resource_snapshot = snapshot
	return self
