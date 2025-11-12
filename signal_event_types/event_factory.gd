extends Object

class_name EventFactory

static func create_event(event_type: EventTypes.TYPE, resource_data: AdjustableResourceData) -> ResourceEventBuilder:
	var builder : ResourceEventBuilder = ResetEventBuilder.new()
	var resource_snapshot: Dictionary = resource_data._to_JSON()
	builder.add_event_type(event_type) \
	.add_resource_snapshot(resource_snapshot)
	var event_types = EventTypes.TYPE
	
	match event_type:
		event_types.CURRENT_RESOURCE_STATE:
			return builder
		event_types.RESOURCE_EXPENDED, event_types.RESOURCE_REFUNDED:
			builder = AdjustmentEventBuilder.copy_from(builder)
		event_types.RESOURCE_RESET:
			builder = ResetEventBuilder.copy_from(builder)
	return builder
