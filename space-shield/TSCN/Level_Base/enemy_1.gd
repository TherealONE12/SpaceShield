extends TextureRect


@onready var enemy_ship = $"."

var shakerMover = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	shakerMover += 1
	if shakerMover == 50:
		position.x += 10
	elif shakerMover == 75:
		position.x -= 20
	elif shakerMover == 100:
		position.x += 10
	elif shakerMover == 125:
		position.y += 20
		shakerMover = 0
