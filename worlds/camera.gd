extends Camera3D

@onready var player: CharacterBody3D = $"../player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#global_position.y = player.global_position.y + (2.797-0.714)

