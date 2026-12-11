extends Control


@export var num_of_icons : int = 5
@export var num_of_strips : int = 5
@export var matches_to_score : int = 3
@export var slots : Array[AnimatedSprite2D] = []

var num_of_rows : int = 3
var values : Array
var matches : Dictionary = {}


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
	_score()

func _set_icon():
	var count = min(slots.size(), values.size())
	
	for i in range(count):
		slots[i].frame = values[i]
	

func _on_machine_spun():
	_spin()

func _score():
	var score_earned : int = 0
	
	for num in values:
		matches[num] = matches.get(num, 0) + 1
	
	for num in matches:
		if matches[num] > matches_to_score:
			print("value ", num, " shows up ", matches[num], " times.")
			score_earned += matches[num]
			print(score_earned)
