extends Node

var jump_velocity = 0
var max_jump_height 


func get_max_jump_height(level):
	var x = get_parent().global_position + (Vector3.UP*level)
	return x

func dist_to_target_jump_height():
	var x = get_parent().global_position.distance_to(get_max_jump_height(1))
	print(x)
	return x

func _start_jump():
	jump_velocity = 1

func _start_fall():
	jump_velocity = -1

func _hang_time(sec:float):
	jump_velocity = 0
	await get_tree().create_timer(sec).timeout

func _jump():
	#_start_jump()
	jump_velocity = dist_to_target_jump_height()



func get_output():
	return jump_velocity

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		_jump()
#@export var jump_curve:Curve
#
#var timer:float = 0
#var timer_speed_scale:float = 1
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#_start_timer()
	#if Input.is_action_just_pressed("ui_accept"):
		#_reset_timer()
#
#
#
#func _start_timer():
	#if timer == 1:
		#return
	#timer += get_process_delta_time() * timer_speed_scale
	#timer = clampf(timer,0,1)
#
#func _reset_timer():
	#timer = 0
#
#func _get_output():
	#print(jump_curve.sample_baked(timer))
	#return (jump_curve.sample_baked(timer))
