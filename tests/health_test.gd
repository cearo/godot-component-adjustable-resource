extends Node2D

@export
var health: Health

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !health:
		health = Health.new()
		var health_data = AdjustableResourceData.new()
		health_data._max_resource = 10
		health_data._starting_resource_value = 10
		health._resource_data = health_data
	var old_health: int = health.current_value
	health.current_value_updated.connect(print_event)
	health.resource_updated.connect(print_resource_event)
	health.resource_at_max.connect(print_max)
	health.resource_at_min.connect(print_min)
	health.resource_decreased.connect(print_decrease)
	print("****** Resource Expenditure Test ******")
	health.expend_resource(1)
	assert(health.current_value == 9)
	print("****** Resource Expenditure Overflow Test ******")
	health.expend_resource(10)
	assert(health.current_value == 0)
	print("****** Resource Refund Test ******")
	health.refund_resource(1)
	assert(health.current_value == 1)
	print("****** Resource Refund Overlfow Test ******")
	health.refund_resource(11)
	assert(health.current_value == 10)
		

func print_event(current_value_amount: int) -> void:
	print("Current Value: " + str(current_value_amount))

func print_resource_event(event: ResourceEvent) -> void:
	event.print_event()

func print_max(overflow: int) -> void:
	print("Max Overflow: " + str(overflow))

func print_min(overflow: int) -> void:
	print("Min Overflow: " + str(overflow))

func print_decrease(amount: int, old_value: int) -> void:
	print("Decrease by: %d, Old Value: %d" % [amount, old_value])
