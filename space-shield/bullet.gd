extends Sprite2D

@onready var sound = $"../SFX2"
var played = false
var SPEED = 600

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sound.stream = preload("res://SFX/Explosion_SFX_08.ogg")
	if Global.asset1Type == 1 and Global.asset1Active and randi() % 12 - Global.asset1 == 1:
		scale.x = 2.0
	else:
		scale.x = 1.0
	if Global.asset2Type == 1 and Global.asset2Active and randi() % 12 - Global.asset2 == 1:
		scale.x = 2.0
	else:
		scale.x = 1.0
	
	if Global.asset1Type == 7 and Global.asset1Active and randi() % 12 - Global.asset1 == 1:
		SPEED = 1000
	else:
		SPEED = 600
	if Global.asset2Type == 7 and Global.asset2Active and randi() % 12 - Global.asset2 == 1:
		SPEED = 1000
	else:
		SPEED = 600
	
	if Global.asset1Type == 3 and Global.asset1Active and randi() % 12 - Global.asset1 == 1:
		scale.x = 2.0
		scale.y = 2.0
	else:
		scale.x = 1.0
		scale.y = 1.0
	if Global.asset2Type == 3 and Global.asset2Active and randi() % 12 - Global.asset2 == 1:
		scale.x = 2.0
		scale.y = 2.0
	else:
		scale.x = 1.0
		scale.y = 1.0



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position.y -= SPEED * delta
	
	var myrect = global_transform * get_rect()
	
	for enemy in get_tree().get_nodes_in_group("enemy"):
		if myrect.intersects(enemy.get_global_transform() * Rect2(Vector2.ZERO, enemy.size)): # Akount for the 180 degrees rotation
			if played == false:
				sound.play()
				enemy.queue_free()
				queue_free()
				played = true
			await get_tree().create_timer(0.2).timeout
			return
	
	var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
	if global_position.y + texture.get_height() < view.position.y:
		queue_free()
