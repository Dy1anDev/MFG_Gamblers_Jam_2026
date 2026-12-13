extends Node2D


var can_pull : bool = false
var is_dragging : bool = false
var has_spun : bool = false

var original_pos : Vector2

var handle_speed : float = 0.5

@onready var pivot_point : Node2D = $Crank/Pivot
@onready var handle : Sprite2D = $Crank/Handle
@onready var arm_texture : Line2D = $ArmTexture

func _ready() -> void:
	original_pos = handle.position

func _process(_delta: float) -> void:
	_spin()

func _on_area_2d_mouse_entered() -> void:
	can_pull = true

func _on_area_2d_mouse_exited() -> void:
	can_pull = false

func _spin():
	if can_pull && Input.is_action_pressed("left_click") && GameManager.num_of_spins > 0:
		is_dragging = true
	else:
		is_dragging = false
	
	arm_texture.set_point_position(1, handle.position)
	
	if is_dragging:
		var pivot_dis = get_global_mouse_position().distance_to(pivot_point.global_position)
		var dis_threshold = 8.0
		#var arm_text_point = arm_texture.get_point_position(1)
		
		handle.position.y = lerp(handle.position.y, get_local_mouse_position().y, handle_speed)
		
		if handle.position.y > pivot_point.position.y:
			handle.position.y = lerp(handle.position.y, original_pos.y, 0.8)
		
		if handle.position.y < original_pos.y:
			handle.position.y = lerp(handle.position.y, original_pos.y, 0.8)
		
		if pivot_dis < dis_threshold && !has_spun:
			has_spun = true
			EventBus.machine_spun.emit()
			
	else:
		handle.position.y = lerp(handle.position.y, original_pos.y, 0.5)
		has_spun = false
