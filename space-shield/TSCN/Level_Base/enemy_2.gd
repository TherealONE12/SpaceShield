extends TextureRect

@onready var ship = $"."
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
	shakerMover += 1
	if shakerMover == 50:
		position.x += 10
	elif shakerMover == 75:
		position.x -= 20
	elif shakerMover == 100:
		position.x += 10
	elif shakerMover == 125:
		shoot()
		shakerMover = 0



func shoot():
	sound.play()
	await get_tree().create_timer(0.2).timeout
	var BulletEnemy = bullet.new()
	BulletEnemy.texture = bullet_text
	get_parent().add_child(BulletEnemy)
	BulletEnemy.global_position = global_position + Vector2( - (size.x / 2), 0)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	
	if event.is_action_pressed("esc"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
