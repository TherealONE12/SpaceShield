extends TextureRect
@onready var ship = $"."
@export var bullet_text: Texture2D
var sound := AudioStreamPlayer.new()

var timer = Timer.new()

const bullet = preload("res://bullet.gd")
var shoot_delay = 1




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var fshot = false
	if Global.asset1Type == 5 and Global.asset1Active and randi() % 12 - Global.asset1 == 1:
		fshot = true
	if Global.asset2Type == 5 and Global.asset2Active and randi() % 12 - Global.asset2 == 1:
		fshot = true
	
	if fshot:
		timer.wait_time = shoot_delay / 2
		timer.autostart = true
		timer.timeout.connect(shoot)
		add_child(timer)
		sound.stream = preload("res://SFX/Beam_Start.ogg")
		add_child(sound)
		ship.visible = true
	else:
		timer.wait_time = shoot_delay
		timer.autostart = true
		timer.timeout.connect(shoot)
		add_child(timer)
		sound.stream = preload("res://SFX/Beam_Start.ogg")
		add_child(sound)
		ship.visible = true
		
	var dshot = false
	if Global.asset1Type == 5 and Global.asset1Active and randi() % 12 - Global.asset1 == 1:
		dshot = true
	if Global.asset2Type == 5 and Global.asset2Active and randi() % 12 - Global.asset2 == 1:
		dshot = true
	
	if dshot:
		timer.wait_time = shoot_delay / 2
		timer.autostart = true
		timer.timeout.connect(dshoot)
		add_child(timer)
		sound.stream = preload("res://SFX/Beam_Start.ogg")
		add_child(sound)
		ship.visible = true
	else:
		timer.wait_time = shoot_delay
		timer.autostart = true
		timer.timeout.connect(shoot)
		add_child(timer)
		sound.stream = preload("res://SFX/Beam_Start.ogg")
		add_child(sound)
		ship.visible = true
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mousePos = get_viewport().get_mouse_position()
	var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
	var min_x = view.position.x
	var max_x = view.end.x - size.x

	if get_tree().get_nodes_in_group("enemy").is_empty() == false and Global.waveCnt >= 0:
		global_position.x = clamp(get_global_mouse_position().x, min_x, max_x)
		position.y = 230
	else:
		timer.stop()
	
	if Global.PlayerIsHit == true:
		ship.visible = false
		timer.stop()




func shoot():
	sound.play()
	await get_tree().create_timer(0.2).timeout
	var Bullet = bullet.new()
	Bullet.texture = bullet_text
	get_parent().add_child(Bullet)
	Bullet.global_position = global_position + Vector2(size.x / 2, 0)

func dshoot():
	sound.play()
	await get_tree().create_timer(0.2).timeout
	var Bullet = bullet.new()
	Bullet.texture = bullet_text
	get_parent().add_child(Bullet)
	Bullet.global_position = global_position + Vector2(size.x / 2, 0)
	sound.play()
	await get_tree().create_timer(0.2).timeout
	var Bullet2 = bullet.new()
	Bullet.texture = bullet_text
	get_parent().add_child(Bullet)
	Bullet.global_position = global_position + Vector2(size.x / 2, 0)
