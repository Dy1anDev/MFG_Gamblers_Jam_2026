extends Node2D


@onready var slot_machine: Node2D = $SlotMachine
@onready var hud: Control = $CanvasLayer/Hud
@onready var animation_player := $AnimationPlayer


func _ready() -> void:
	EventBus.machine_spun.connect(_on_machine_spun)
	EventBus.upgrade_selected.connect(_on_upgrade_selected)
	EventBus.round_win.connect(_on_round_win)
	EventBus.round_lose.connect(_on_round_lose)
	
func _process(_delta: float) -> void:
	_end_round()

func _on_machine_spun():
	print('LETS GO GAMBLING WOOO')
	GameManager.num_of_spins -= 1

func _on_round_win():
	animation_player.play("SlotMachineHide")

func _on_round_lose():
	animation_player.play("SlotMachineHide")

func _on_upgrade_selected():
	_start_round()

func _end_round():
	#check if player won or losed the round
	if GameManager.num_of_spins == 0 && GameManager.round_ended == false:
		if GameManager.total_score <= GameManager.required_score:
			GameManager.round_ended = true
			EventBus.round_lose.emit()
			print("you lose")
		else: 
			GameManager.round_ended = true
			EventBus.round_win.emit()
			print("you win!!")
	if GameManager.total_score >= GameManager.required_score && GameManager.round_ended == false:
		GameManager.round_ended = true
		EventBus.round_win.emit()
		print("you win!!")
	
	#hide slot machine if round is finished
	#if GameManager.round_ended == true:
		#animation_player.play("SlotMachineHide")

func _start_round():
	GameManager.round_ended = false
	GameManager.required_score = round(GameManager.required_score * 1.5)
	GameManager.total_score = 0
	GameManager.num_of_spins = GameManager.max_spins
	GameManager.round_num += 1
	
	await hud.animation_player.animation_finished
	animation_player.play("SlotMachineShow")
	await animation_player.animation_finished
	animation_player.play("idle")
