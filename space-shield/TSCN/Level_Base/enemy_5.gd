extends TextureRect


@onready var enemy_ship = $"."
@onready var player_ship = $"../Player"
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
		
		if randi() % 500 == 1:
			position.y += 40
			explosion.visible = true
			explosion.play("default")
			sound.play()
			await get_tree().create_timer(0.4).timeout
			queue_free()
	
