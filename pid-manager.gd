extends Node
@onready var player: CharacterBody3D = $".."

var current_error = 0.0
var sum_of_error = 0.0
var change_in_error = 0.0
var last_error = 0.0
var output = 0.0

var target_x = 0

var LANE_ONE_POS = 1.6
var LANE_TWO_POS = 0
var LANE_TREE_POS = -1.4

var agressiveness = 10.0 # Kp
var memory = 0.2       # Ki
var damper = 0#0#0.5       # Kd


var z_current_error = 0.0
var z_sum_of_error = 0.0 
var z_change_in_error = 0.0
var z_last_error = 0.0
var z_output = 0.0
var target_z = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	match_player_lane_with_pos()
	move_x(target_x)
	move_z(target_z)
	z_output = (z_current_error * agressiveness) + (z_sum_of_error * memory) + (z_change_in_error * damper)
	output = (current_error * agressiveness) + (sum_of_error * memory) + (change_in_error * damper)


func move_x(target_x):
	current_error =  target_x - player.global_position.x
	sum_of_error += current_error *  get_physics_process_delta_time()
	change_in_error = (current_error - last_error) / get_physics_process_delta_time()
	last_error = current_error

func move_z(target_z):
	z_current_error =  target_z - player.global_position.z
	z_sum_of_error += z_current_error *  get_physics_process_delta_time()
	z_change_in_error = (z_current_error - z_last_error) / get_physics_process_delta_time()
	z_last_error = z_current_error

func match_player_lane_with_pos():
	match player.lane:
		1:
			target_x = LANE_ONE_POS
		2:
			target_x = LANE_TWO_POS
		3: 
			target_x = LANE_TREE_POS
