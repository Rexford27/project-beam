extends Node

@export var jump_curve:Curve

var timer:float = 0
var timer_speed_scale:float = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_start_timer()
	#_get_output()



func _start_timer():
	if timer == 1:
		return
	timer += get_process_delta_time() * timer_speed_scale
	timer = clampf(timer,0,1)

func _reset_timer():
	timer = 0

func _get_output():
	print((abs(1 - jump_curve.sample_baked(timer))))
	return (abs(1 - jump_curve.sample_baked(timer)))
