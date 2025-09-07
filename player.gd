extends CharacterBody3D

var gravity = 1
var move_speed = 10
var lane = 2

@onready var jump_settings: Node = $"jump-settings"
@onready var pid_manager: Node = $"pid-manager"

func _physics_process(delta: float) -> void:
	apply_controls()
	velocity.y = jump_settings.get_output() * 8
	velocity.x = pid_manager.output 
	velocity.z = 0
	#velocity.x = move_toward(global_position.x,-1,move_speed)
	move_and_slide()

func apply_controls():
	if Input.is_action_just_pressed("left"):
		lane += 1
	if Input.is_action_just_pressed("right"):
		lane -= 1
	lane = clampi(lane,1,3)
	print(lane)

#const SPEED = 5.0
#const JUMP_VELOCITY = 4.5
#
## Get the gravity from the project settings to be synced with RigidBody nodes.
#var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
#
#
#func _physics_process(delta: float) -> void:
	## Add the gravity.
	#if not is_on_floor():
		#velocity.y -= gravity * delta
#
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
#
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	#if direction:
		#velocity.x = direction.x * SPEED
		#velocity.z = direction.z * SPEED
	#else:
		#velocity.x = 0#move_toward(velocity.x, 0, SPEED)
		#velocity.z = 0#move_toward(velocity.z, 0, SPEED)
#
	#move_and_slide()
