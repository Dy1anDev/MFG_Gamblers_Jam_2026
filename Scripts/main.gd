extends Node2D



func _ready() -> void:
	EventBus.machine_spun.connect(_on_machine_spun)
	


func _on_machine_spun():
	print('LETS GO GAMBLING WOOO')
