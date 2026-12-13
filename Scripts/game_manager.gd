extends Node

var total_score : int
var required_score : int = 500
var score_multiplier : float = 1.0

var round_num : int = 1
var num_of_spins : int = 3
var max_spins : int = 3
var round_ended : bool = false

func _reset():
	round_num = 1
	num_of_spins = 3
	max_spins = 3
	round_ended = false
	total_score = 0
	required_score = 500
	score_multiplier = 1.0
