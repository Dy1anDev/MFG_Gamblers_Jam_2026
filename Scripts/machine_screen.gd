extends Control


@export var num_of_icons : int = 5
@export var matches_to_score : int = 3
@export var slots : Array[AnimatedSprite2D] = []

#Scoring variables
@export var score_multiplier : float = 1.0
@export var icon_1_score : int
@export var icon_2_score : int
@export var icon_3_score : int
@export var icon_4_score : int
@export var icon_5_score : int

var num_of_rows : int = 3
var num_of_strips : int = 5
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
		if matches[num] >= matches_to_score:
			print("value ", num, " shows up ", matches[num], " times.")
			if num == 0:
				score_earned += icon_1_score * matches[num]
			if num == 1:
				score_earned += icon_2_score * matches[num]
			if num == 2:
				score_earned += icon_3_score * matches[num]
			if num == 3:
				score_earned += icon_4_score * matches[num]
			if num == 4:
				score_earned += icon_5_score * matches[num]
			print("score earned: ", score_earned)
	
	GameManager.total_score += round(score_earned * score_multiplier)
	print(GameManager.total_score)
	score_earned = 0
	matches.clear()
