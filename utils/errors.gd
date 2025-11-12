extends Node

class_name Errors

enum ERROR_TYPES {
	VALUE_BOUNDS_OVERFLOW,
	RESOURCE_CONSTRAINT_VIOLATION,
}

static func throw_error(type: ERROR_TYPES, message: String) -> void:
	var ERROR_KEYS = ERROR_TYPES.keys()
	var ERROR_HEADER = "***** %s *****\n"
	print("\n****** BEGIN ERROR ******\n")
	match type:
		ERROR_TYPES.VALUE_BOUNDS_OVERFLOW:
			print(ERROR_HEADER % ERROR_KEYS[ERROR_TYPES.VALUE_BOUNDS_OVERFLOW])
			push_warning(message)
		ERROR_TYPES.RESOURCE_CONSTRAINT_VIOLATION:
			print(ERROR_HEADER % ERROR_KEYS[ERROR_TYPES.RESOURCE_CONSTRAINT_VIOLATION])
			push_error(message)
	print_stack()
	print("\n*** END ERROR ***\n")
