extends Control


@export var num_of_icons : int = 5
@export var matches_to_score : int = 3
@export var slots : Array[AnimatedSprite2D] = []

#Scoring variables
#@export var score_multiplier : float = 1.0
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
	_connect_signals()

func _connect_signals():
	EventBus.machine_spun.connect(_on_machine_spun)
	EventBus.mult_upgraded.connect(_on_mult_upgraded)
	EventBus.scoring_upgraded.connect(_on_scoring_upgraded)
	EventBus.spins_upgraded.connect(_on_spins_upgraded)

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
	
	GameManager.total_score += round(score_earned * GameManager.score_multiplier)
	print(GameManager.total_score)
	score_earned = 0
	matches.clear()


func _on_scoring_upgraded():
	icon_1_score += 10
	icon_2_score += 10
	icon_3_score += 10
	icon_4_score += 10
	icon_5_score += 10
	print("score upgraded")

func _on_mult_upgraded():
	GameManager.score_multiplier += 0.2
	print("score_multiplier")

func _on_spins_upgraded():
	GameManager.max_spins += 1
	print(GameManager.num_of_spins)
