extends Control


@export var num_of_icons : int = 5
@export var num_of_strips : int = 5
@export var slots : Array[AnimatedSprite2D] = []
var num_of_rows : int = 3
var values : Array

func _ready() -> void:
	EventBus.machine_spun.connect(_on_machine_spun)

func _spin():
	_get_values()
	_set_icon()

func _get_values():
	values = []
	
	for i in num_of_rows:
		for n in num_of_strips:
			values.append(randi_range(0, num_of_icons - 1))
	print(values)

#func _get_icon(number):
	#return number
	
func _set_icon():
	var count = min(slots.size(), values.size())
	
	for i in range(count):
		slots[i].frame = values[i]
	

func _on_machine_spun():
	_spin()
