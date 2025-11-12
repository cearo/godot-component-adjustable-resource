extends Node

class_name AdjustableResource

@export 
var _resource_data: AdjustableResourceData:
	set(_value):
		_resource_data = _value
		self._ready()

@export
var _available_resource: int:
	get():
		return _resource_data._available_resource
	set(_value):
		_resource_data._available_resource = _value

## Maximum is the overall resource value maximum for the game.
@export
var _maximum: int:
	get():
		return _resource_data._max_resource
	set(_value):
		_resource_data._max_resource = _value

## Minimum is the overall resource value minimum for the game.
@export
var _minimum: int:
	get():
		return _resource_data._min_resource
	set(_value):
		_resource_data._min_resource = _value

@export
var _total: int:
	get():
		return _resource_data._total_resource
	set(_value):
		_resource_data._total_resource = _value

@export
var _starting_amount: int:
	get():
		return _resource_data._starting_resource_value
	set(_value):
		_resource_data._starting_resource_value = _value

@export
var _total_expended_amount: int:
	get():
		return _resource_data._expended_resource
	set(_value):
		_resource_data._expended_resource = _value

@export
var _total_refunded_amount: int:
	get():
		return _resource_data._refunded_resource
	set(_value):
		_resource_data._refunded_resource = _value

@export
var _total_overflow: int:
	get():
		return _resource_data._total_overflow
	set(_value):
		_resource_data._total_overflow = _value

@export
var _total_underflow: int:
	get():
		return _resource_data._total_underflow
	set(_value):
		_resource_data._total_underflow = _value

@export
var _allow_overflow: bool:
	get():
		return _resource_data._allow_overflow
	set(_value):
		_resource_data._allow_overflow = _value

func expend_resource(amount: int) -> void:
	_resource_data.expend_resource(amount)

func refund_resource(amount: int) -> void:
	_resource_data.refund_resource(amount)
