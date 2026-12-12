extends TextureRect


@onready var enemy_ship = $"."
@onready var player_ship = $"../Player"
@onready var blocker = $"../Player/ColorRect"
@onready var explosion = $AnimatedSprite2D
var shakerMover = 0
var sound := AudioStreamPlayer.new()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	explosion.visible = false
	explosion.stop()
	sound.stream = load("res://SFX/Explosion_SFX_08.ogg")
	add_child(sound)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.PlayerIsHit:
		var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
		if not view.position.y - 100 > enemy_ship.position.y:
			enemy_ship.position.y += 8
	else:
		shakerMover += 1
		if shakerMover == 20:
			if enemy_ship.position.x > player_ship.position.x + player_ship.size.x:
				position.x -= 10
			elif enemy_ship.position.x < player_ship.position.x - player_ship.size.x:
				position.x += 10
			else:
				position.y += 10
		elif shakerMover == 40:
			position.y += 20
			shakerMover = 0
			if is_in_group("block") and enemy_ship.global_position.y - player_ship.global_position.y < 40 and blocker.visible:
				queue_free()
			if is_in_group("enemy") and enemy_ship.global_position.y - player_ship.global_position.y < 40:
				global_position.y -= global_position.y - player_ship.global_position.y + 4
				
		var myrect = enemy_ship.get_global_transform() * get_rect()
		if randi() % 1000 == 1 and is_in_group("enemy"):
			position.y += 40
			explosion.global_position = global_position
			explosion.visible = true
			explosion.play("default")
			sound.play()
			await get_tree().create_timer(0.4).timeout
			queue_free()
		elif is_in_group("enemy") and myrect.intersects(blocker.get_global_transform() * Rect2(Vector2.ZERO, player_ship.size)) and blocker.visible:
			explosion.global_position = global_position
			explosion.visible = true
			explosion.play("default")
			sound.play()
			await get_tree().create_timer(0.4).timeout
			queue_free()
		elif is_in_group("enemy") and myrect.intersects(player_ship.get_global_transform() * Rect2(Vector2.ZERO, player_ship.size)):
			explosion.global_position = global_position
			explosion.visible = true
			explosion.play("default")
			sound.play()
			await get_tree().create_timer(0.4).timeout
			Global.PlayerIsHit = true
			queue_free()
