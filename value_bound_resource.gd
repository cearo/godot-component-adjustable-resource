extends AdjustableResource

class_name ValueBoundResource

signal resource_updated(event: ResourceEvent)
signal resource_expended(event: ResourceEvent)
signal resource_refunded(event: ResourceEvent)
signal resource_reset(event: ResourceEvent)

@export 
var resource_data: AdjustableResourceData:
	set(_value):
		_resource_data = _value
		self._ready()

## Maximum is the overall resource value maximum for the game.
## Setting this value will affect Starting and Total Resource values
## if the new Max is less than their current values.
@export
var maximum: int:
	set(_value):
		_maximum = _value
		if _value < total:
			total = _value
		if _value < starting_amount:
			starting_amount = _value

## Minimum is the overall resource value minimum for the game.
## Setting this value will affect Starting and Total Resource values
## if the new Min is greater than their current values.
@export
var minimum: int:
	get():
		return _minimum
	set(_value):
		_minimum = _value
		if _value > total:
			total = _value
		if _value > starting_amount:
			starting_amount = _value

@export
var total: int:
	get():
		return _total
	set(_value):
		_total = _value
		if _value < _available_resource:
			_available_resource = _value
		if _value < starting_amount:
			starting_amount = _value

@export
var starting_amount: int:
	get():
		return _starting_amount
	set(_value):
		_starting_amount = _value

@export
var total_expended_amount: int:
	get():
		return _total_expended_amount
	set(_value):
		_total_expended_amount = _value

@export
var total_refunded_amount: int:
	get():
		return _total_refunded_amount
	set(_value):
		_total_refunded_amount = _value

@export
var total_overflow: int:
	get():
		return _total_overflow
	set(_value):
		_total_overflow = _value

@export
var total_underflow: int:
	get():
		return _total_underflow
	set(_value):
		_total_underflow = _value

@export
var allow_overflow: bool:
	get():
		return _allow_overflow
	set(_value):
		_allow_overflow = _value

func _ready() -> void:
	_available_resource = starting_amount
	total = starting_amount

func expend_resource(amount: int) -> void:
	var old_available_amount: int = _available_resource
	super.expend_resource(amount)
	
	var event_builder: ResourceEventBuilder = EventFactory \
	.create_event(EventTypes.TYPE.RESOURCE_EXPENDED, _resource_data) \
	.add_amount_adjusted(amount) \
	.add_old_available_amount(old_available_amount) \
	.add_new_available_amount(_available_resource)
	
	var event: ResourceEvent = event_builder.build()
	resource_expended.emit(event)
	resource_updated.emit(event)

func refund_resource(amount: int) -> void:
	var old_amount_available: int = _available_resource
	super.refund_resource(amount)
	
	var event_builder: ResourceEventBuilder = EventFactory \
	.create_event(EventTypes.TYPE.RESOURCE_REFUNDED, _resource_data) \
	.add_amount_adjusted(amount) \
	.add_old_available_amount(old_amount_available) \
	.add_new_available_amount(_available_resource)
	
	var event: ResourceEvent = event_builder.build()
	resource_refunded.emit(event)
	resource_updated.emit(event)

func deplete_resource() -> void:
	var old_amount_available: int = _available_resource
	var event_builder: AdjustmentEventBuilder = EventFactory \
	.create_event(EventTypes.TYPE.RESOURCE_EXPENDED, _resource_data) \
	.add_old_available_amount(old_amount_available)
	
	_resource_data._deplete_resource()
	
	event_builder.add_new_available_amount(_available_resource) \
	.add_amount_adjusted(_available_resource - old_amount_available)
	
	var event = event_builder.build()
	resource_expended.emit(event)
	resource_updated.emit(event)

func refill_resource() -> void:
	var old_amount_available: int = _available_resource
	_resource_data._refill_resource()
	var event: ResourceEvent = AdjustmentEventBuilder.build_event(EventTypes.TYPE.RESOURCE_REFUNDED, _resource_data)
	event.amount_adjusted = _available_resource - old_amount_available
	event.old_available_amount = old_amount_available
	resource_refunded.emit(event)
	resource_updated.emit(event)

func reset_usage() -> void:
	var event_builder: ResourceEventBuilder = ResetEventBuilder.new()
	event_builder.add_event_type(EventTypes.TYPE.RESOURCE_RESET)
	event_builder.add_old_resource_snapshot(_resource_data._to_JSON())
	var old_available = _available_resource
	_resource_data._reset_resource_usage()
	event_builder.add_resource_snapshot(_resource_data._to_JSON())
	var event: ResourceEvent = event_builder.build()
	resource_reset.emit(event)
	resource_updated.emit(event)

func will_adjustment_overflow(adjustment_amount: int) -> bool:
	return _resource_data._will_adjustment_overflow(adjustment_amount)
	
