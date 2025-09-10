extends Node3D

var carrier_speed =25
var carrier_size = 200
const CARRIER = preload("res://worlds/carrier.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#var new_carrier = CARRIER.instantiate()
	#add_child(new_carrier)
	#new_carrier.global_position = last_carrier.global_position - last_carrier.global_basis.z * carrier_size
#


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var last_carrier = get_child(get_child_count()-1) as StaticBody3D
	if global_position.distance_to(last_carrier.global_position) >= carrier_size:
		var new_carrier = CARRIER.instantiate()
		add_child(new_carrier)
		new_carrier.global_position = last_carrier.global_position - last_carrier.global_basis.z * carrier_size

