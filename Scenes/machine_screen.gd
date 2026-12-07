extends Node2D


@export var num_of_icons : int = 5
@export var num_of_strips : int = 5
var num_of_rows : int = 3
var values : Array

func _ready() -> void:
	_get_values()


func _get_values():
	values = []
	
	for n in num_of_icons:
		values.append(randi_range(0, num_of_icons - 1))
	print(values)
