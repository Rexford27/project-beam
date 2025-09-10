extends Camera3D

@onready var player: CharacterBody3D = $"../player"

# PID state (must be Vector2 now)
var current_error: Vector2 = Vector2.ZERO
var sum_of_error: Vector2 = Vector2.ZERO
var change_in_error: Vector2 = Vector2.ZERO
var last_error: Vector2 = Vector2.ZERO
var output: Vector2 = Vector2.ZERO

# PID tuning
var agressiveness: float = 10.0 # Kp
var memory: float = 0.2        # Ki
var damper: float = 0.0        # Kd

# Height constants
var HEIGHT_ONE_POS: float = (2.797 - 0.714)
var HEIGHT_TWO_POS: float =(4.797 - 0.714)
var HEIGHT_THREE_POS: float = (6.797 - 0.714)

var target: Vector2 = Vector2.ZERO

func _physics_process(delta: float) -> void:
	# start with player x/y
	target = Vector2(player.global_position.x, player.global_position.y)
	
	# adjust target.y according to height level
	match_player_height_with_pos()

	# run PID
	var current = Vector2(global_position.x, global_position.y)
	output = move_to_target(target, current, delta)

	# apply movement
	global_position.x += output.x * delta
	if sign(player.velocity.y) == -1:
		global_position.y = lerp(global_position.y, (player.global_position.y + 0.714), 2*delta)
	else:
		global_position.y += output.y * delta  * 0.5

var z =1.0
func _process(delta: float) -> void:

	global_rotation.z = z#lerp(global_rotation.z,z,delta)
	await get_tree().create_timer(1).timeout
	randomize()
	if sign(z) == 1:
		z *= -1.0
	else:
		z = 1.0
	await get_tree().create_timer(1).timeout

# General reusable PID function for 2D (x and y)
func move_to_target(target: Vector2, current: Vector2, delta: float) -> Vector2:
	current_error = target - current
	sum_of_error += current_error * delta
	change_in_error = (current_error - last_error) / delta if delta > 0 else Vector2.ZERO
	last_error = current_error

	return (current_error * agressiveness) + (sum_of_error * memory) + (change_in_error * damper)

# Match height level to constants
func match_player_height_with_pos():
	match player.height_level:
		1:
			target.y = HEIGHT_ONE_POS
		2:
			target.y = HEIGHT_TWO_POS
		3:
			target.y = HEIGHT_THREE_POS
