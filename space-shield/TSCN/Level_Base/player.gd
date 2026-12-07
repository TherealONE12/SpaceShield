extends TextureRect

@onready var ship = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.MOUSE_MODE_CAPTURED


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var mousePos = get_viewport().get_mouse_position()
	
	ship.position.x = mousePos.x
	ship.position.y = 230
