extends ResourceEventBuilder

class_name AdjustmentEventBuilder

func _init() -> void:
	_resource_event = ResourceAdjustmentEvent.new()

static func copy_from(event_builder: ResourceEventBuilder) -> AdjustmentEventBuilder:
	var new_builder = AdjustmentEventBuilder.new()
	var copy_from_event: ResourceEvent = event_builder._resource_event
	new_builder.add_event_type(copy_from_event.event_type) \
	.add_resource_snapshot(copy_from_event.resource_snapshot)
	return new_builder

func add_amount_adjusted(amount_adjusted: int) -> ResourceEventBuilder:
	_resource_event.amount_adjusted = amount_adjusted
	return self

func add_old_available_amount(old_available_amount: int) -> ResourceEventBuilder:
	_resource_event.old_available_amount = old_available_amount
	return self

func add_new_available_amount(new_available_amount: int) -> ResourceEventBuilder:
	_resource_event.new_available_amount = new_available_amount
	return self

func add_amount_overflowed(amount_overflowed: int) -> ResourceEventBuilder:
	_resource_event.amount_overflowed = amount_overflowed
	return self
