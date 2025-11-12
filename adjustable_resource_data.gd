extends ResourceData

class_name AdjustableResourceData

## _max_resource cannot be less than _min_resource
@export
var _max_resource: int = 0:
	set(_value):
		if _value < _min_resource and _min_resource < 0:
			var error_message = _OVERFLOW_ERROR_MSG.format(["_max_resource",_value, self.to_string()])
			print(error_message)
			Errors.throw_error(Errors.ERROR_TYPES.RESOURCE_CONSTRAINT_VIOLATION, 
			"\n***Set _max_resource failed constraint: _value: %d, cannot be less than _min_resource: %d\n"
			% [_value, _min_resource])
			_value = _min_resource
		_max_resource = _value

## _min_resource cannot be more than _max_resource
@export
var _min_resource: int = 0:
	set(_value):
		if _value > _max_resource and _max_resource != 0:
			var error_message = _OVERFLOW_ERROR_MSG.format(["_min_resource",_value, self.to_string()])
			print(error_message)
			Errors.throw_error(Errors.ERROR_TYPES.VALUE_BOUNDS_OVERFLOW, error_message)
			_value = _max_resource
		_min_resource = _value

## _starting_resource_value, _available_resource, and _total_resource
## are all bound by the _min_resource and _max_resource constraints.
@export
var _starting_resource_value: int = 0:
	set(_value):
		if _will_resource_overflow(_value):
			var error_message = _OVERFLOW_ERROR_MSG.format(["_starting_resource_value",_value, self.to_string()])
			print(error_message)
			Errors.throw_error(Errors.ERROR_TYPES.VALUE_BOUNDS_OVERFLOW, error_message)
		_starting_resource_value = clampi(_value, _min_resource, _max_resource)

@export
var _available_resource: int = 0:
	set(_value):
		if _will_resource_overflow(_value):
			var error_message = _OVERFLOW_ERROR_MSG.format(["_available_resource",_value, self.to_string()])
			print(error_message)
			Errors.throw_error(Errors.ERROR_TYPES.VALUE_BOUNDS_OVERFLOW, error_message)
		_available_resource = clampi(_value, _min_resource, _max_resource)

@export
var _total_resource: int = 0:
	set(_value):
		if _will_resource_overflow(_value):
			var error_message = _OVERFLOW_ERROR_MSG.format(["_total_resource",_value, self.to_string()])
			print(error_message)
			Errors.throw_error(Errors.ERROR_TYPES.VALUE_BOUNDS_OVERFLOW, error_message)
		_total_resource = clampi(_value, _min_resource, _max_resource)

## _expended_resource and _refunded_resource are not bound as they are just data points to maybe 
## collect total expenditure/refund information.
@export
var _expended_resource: int = 0
@export
var _refunded_resource: int = 0
@export
var _total_overflow: int = 0
@export
var _total_underflow: int = 0
@export
var _allow_overflow: bool = false

func expend_resource(amount: int) -> void:
	if amount == 0:
		return
	elif amount > 0:
		amount *= -1
	_expended_resource += amount
	_available_resource += amount

func refund_resource(amount: int) -> void:
	if amount == 0:
		return
	amount = abs(amount)
	_refunded_resource += amount
	_available_resource += amount

func _refill_resource() -> void:
	_available_resource = _total_resource

func _deplete_resource() -> void:
	_available_resource = _min_resource

func _will_resource_overflow(new_value: int) -> bool:
	return new_value > _max_resource or new_value < _min_resource

func _will_adjustment_overflow(amount: int) -> bool:
	var adjusted_resource = _available_resource + amount
	return adjusted_resource < _min_resource or adjusted_resource > _max_resource

func _reset_resource_usage() -> void:
	_expended_resource = 0
	_refunded_resource = 0
	_available_resource = _starting_resource_value
	_total_resource = _starting_resource_value

func _to_string() -> String:
	return JSON.stringify({
		"_min_resource" : _min_resource,
		"_max_resource" : _max_resource,
		"_available_resource" : _available_resource,
		"_starting_resource_value" : _starting_resource_value,
		"_total_resource" : _total_resource,
		"_expended_resource" : _expended_resource,
		"_refunded_resource" : _refunded_resource,
		"_total_overflow" : _total_overflow,
		"_total_underflow" : _total_underflow,
		"_allow_overflow" : _allow_overflow,
	}, "\t")

func _to_JSON() -> Dictionary:
	return JSON.parse_string(self._to_string())

var _OVERFLOW_ERROR_MSG: String = "\n***Set {0} overflowed with value: {1}!
\nResource State:\n{2}\n***\n"
