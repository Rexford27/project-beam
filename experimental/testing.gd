extends Node2D

@onready var a: Sprite2D = $a
@onready var b: Sprite2D = $b

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.

var current_error : Vector2#= 0.0
var sum_error : Vector2 #= 0.0
var change_in_error : Vector2 #= 0.0
var last_error : Vector2
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_accept"):
		a.scale += Vector2(0.01,0.01)
	else:
		var target = b.scale#.global_position
		current_error = target - a.scale
		sum_error += current_error * delta
		change_in_error = (last_error - current_error) / delta
		last_error = current_error
		
		var output = (current_error * 5) + (sum_error * 0) + (change_in_error * 0.9)
		print(output.x)
		a.scale += output * delta
