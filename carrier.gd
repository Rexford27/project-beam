extends StaticBody3D
@onready var layout_spawner: Node3D = $"layout-spawner"
const TRAIN_YARD_1 = preload("res://worlds/train-yard-1.tscn")
const TRAIN_YARD_2 = preload("res://worlds/train-yard-2.tscn")
const TRAIN_YARD_3 = preload("res://worlds/train-yard-3.tscn")


var selected_layout

var section_layout_id


var layout_dice = 0
var carrier_speed
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	carrier_speed = get_parent().carrier_speed
	randomize()
	layout_dice = randi_range(1,2)
	if layout_dice == 1:
		selected_layout = TRAIN_YARD_1
	if layout_dice == 2:
		selected_layout = TRAIN_YARD_2
	selected_layout = selected_layout as PackedScene
	layout_spawner.add_child(selected_layout.instantiate())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	global_position -= global_basis.z * -carrier_speed * delta


func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()
	print("delete")

func get_section_layout():
	pass
	#match  section_layout_id:
		#pass

