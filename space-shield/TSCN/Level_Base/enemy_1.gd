extends TextureRect


@onready var enemy_ship = $"."

var shakerMover = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.PlayerIsHit:
		var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
		if not view.position.y - 100 > enemy_ship.position.y:
			enemy_ship.position.y += 8
	else:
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
			
	
		
	
