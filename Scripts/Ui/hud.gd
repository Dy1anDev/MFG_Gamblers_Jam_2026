extends Control


@onready var score_label := $Sidebar/Panel/Score

func _ready() -> void:
	pass 



func _process(_delta: float) -> void:
	score_label.text = str(GameManager.total_score)
