extends Control


@onready var score_label := $Sidebar/TotalScore/Score
@onready var required_score := $Sidebar/RequiredScore/Score
@onready var round_num := $Sidebar/Round/RoundNum
@onready var spins_left := $Sidebar/Spins/SpinsLeft
@onready var mult_amount: Label = $Sidebar/Multiplier/MultAmount

#upgrade menu variables
@onready var upgrade_panel := $UpgradePanel
@onready var animation_player := $AnimationPlayer

#lose screen variables
@onready var lose_screen := $LoseScreen
@onready var retry_button := $LoseScreen/RetryButton
@onready var menu_button := $LoseScreen/MenuButton


func _ready() -> void:
	EventBus.round_win.connect(_on_round_win)
	EventBus.round_lose.connect(_on_round_lose)
	EventBus.upgrade_selected.connect(_on_upgrade_selected)
	lose_screen.hide()

func _process(_delta: float) -> void:
	score_label.text = "$" + str(GameManager.total_score)
	required_score.text = "$" + str(GameManager.required_score)
	round_num.text = "Round " + str(GameManager.round_num)
	spins_left.text = str(GameManager.num_of_spins)
	mult_amount.text = str(GameManager.score_multiplier)

func _on_round_win():
	animation_player.play("UpgradeMenuShow")

func _on_round_lose():
	lose_screen.show()
	animation_player.play("LoseScreenShow")
	

func _on_upgrade_selected():
	animation_player.play("UpgradeMenuHide")

func _on_upgrade_spins_button_button_up() -> void:
	EventBus.spins_upgraded.emit()
	EventBus.upgrade_selected.emit()

func _on_upgrade_mult_button_button_up() -> void:
	EventBus.mult_upgraded.emit()
	EventBus.upgrade_selected.emit()

func _on_upgrade_scoring_button_button_up() -> void:
	EventBus.scoring_upgraded.emit()
	EventBus.upgrade_selected.emit()

func _on_retry_button_button_up() -> void:
	GameManager._reset()
	get_tree().reload_current_scene()

func _on_menu_button_button_up() -> void:
	GameManager._reset()
	get_tree().change_scene_to_file("res://Scenes/Ui/main_menu.tscn")
