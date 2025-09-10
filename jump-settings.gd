extends Node
@export var jump_curve:Curve

var timer:float = 0
var timer_speed_scale:float = 1.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_start_timer()
	if Input.is_action_just_pressed("up") or Input.is_action_just_pressed('ui_accept'):
		_reset_timer()


func apply_jump():
	_reset_timer()

func _start_timer():
	if timer == 1:
		return
	if timer > 0.25 and timer < 0.75:
		timer += get_process_delta_time() * timer_speed_scale * 0.7
	else:
		timer += get_process_delta_time() * timer_speed_scale
	timer = clampf(timer,0,1)

func _reset_timer():
	timer = 0

func get_output():
	return (jump_curve.sample_baked(timer)) * timer_speed_scale
