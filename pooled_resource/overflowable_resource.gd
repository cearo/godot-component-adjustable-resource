extends ValueBoundResource

class_name OverflowableResource

signal current_value_updated(current_value: int)
signal resource_increased(adjustment: int, old_value: int)
signal resource_decreased(adjustment: int, old_value: int)
signal resource_at_min(overflow: int)
signal resource_at_max(overflow: int)

var current_value: int:
	get():
		return _available_resource
	set(_value):
		current_value_updated.emit(_value)
		_available_resource = _value

func expend_resource(amount: int) -> void:
	if amount == 0:
		return
	elif amount > 0:
		# amount will always be negative as expending is a subtractive operation.
		amount *= -1
		
	if will_adjustment_overflow(amount):
		var overflow = minimum - (current_value + amount)
		# subtracting the overflow amount from the amount to be expended to prevent overflow.
		amount += abs(overflow)
		if allow_overflow:
			total_underflow -= overflow
			resource_at_min.emit(overflow)
		
	resource_decreased.emit(amount, current_value)
	super.expend_resource(amount)

func refund_resource(amount: int) -> void:
	if amount == 0:
		return
	# amount will always be positive as refunded is an additive operation.
	amount = abs(amount)
		
	if will_adjustment_overflow(amount):
		var overflow = maximum - (current_value + amount)
		amount -= abs(overflow)
		if allow_overflow:
			total_overflow += overflow
			resource_at_max.emit(overflow)
	resource_increased.emit(amount, current_value)
	super.refund_resource(amount)

func increase_total_by(amount: int, regen_resource: bool = false) -> int:
	amount = abs(amount)
	total += amount
	if regen_resource:
		refund_resource(amount)
	return total

func decrease_total_by(amount: int, degen_resource: bool = false) -> int:
	amount = abs(amount)
	total -= amount
	if degen_resource:
		expend_resource(amount)
	return total
