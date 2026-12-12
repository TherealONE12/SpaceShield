extends Sprite2D

var sound := AudioStreamPlayer.new()
var played = false
const SPEED = 850


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sound.stream = preload("res://SFX/Explosion_SFX_08.ogg")
	add_child(sound)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += SPEED * delta
	
	var myrect = global_transform * get_rect()
	
	for enemy in get_tree().get_nodes_in_group("block"):
		if myrect.intersects(enemy.get_global_transform() * Rect2(Vector2.ZERO, enemy.size)) and Global.block_active: # Akount for the 180 degrees rotation
			Global.block_active = false
			queue_free()
	
	for enemy in get_tree().get_nodes_in_group("players"):
		if myrect.intersects(enemy.get_global_transform() * Rect2(Vector2.ZERO, enemy.size)): # Akount for the 180 degrees rotation
			if played == false:
				sound.play()
				Global.PlayerIsHit = true
				played = true
			await get_tree().create_timer(0.2).timeout
			return
	
	var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
	if global_position.y + texture.get_height() > view.end.y:
		queue_free()
