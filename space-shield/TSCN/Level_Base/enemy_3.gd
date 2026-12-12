extends TextureRect

@onready var enemy_ship = $"."
@export var bullet_text: Texture2D
var sound := AudioStreamPlayer.new()
var shakerMover = 0
const bullet = preload("res://bullet_enemy.gd")
var shoot_delay = 1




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
			shoot()
			await get_tree().create_timer(0.1).timeout
			shoot()
			await get_tree().create_timer(0.1).timeout
			shoot()
			shakerMover = 0



func shoot():
	sound.play()
	await get_tree().create_timer(0.2).timeout
	var BulletEnemy = bullet.new()
	BulletEnemy.texture = bullet_text
	get_parent().add_child(BulletEnemy)
	BulletEnemy.global_position = global_position + Vector2( - (size.x / 2), 0)
