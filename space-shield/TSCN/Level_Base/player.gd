extends TextureRect

@onready var ship = $"."
@export var bullet_text: Texture2D
var sound := AudioStreamPlayer.new()

const bullet = preload("res://bullet.gd")
var shoot_delay = 1




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.timer.wait_time = shoot_delay
	Global.timer.autostart = true
	Global.timer.timeout.connect(shoot)
	add_child(Global.timer)
	sound.stream = preload("res://SFX/Beam_Start.ogg")
	add_child(sound)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mousePos = get_viewport().get_mouse_position()
	var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
	var min_x = view.position.x
	var max_x = view.end.x - size.x

	if get_tree().get_nodes_in_group("enemy").is_empty() == false and Global.waveCnt >= 0:
		global_position.x = clamp(get_global_mouse_position().x, min_x, max_x)
		position.y = 230
	
	if Global.PlayerIsHit == true:
		Global.timer.stop()
		



func shoot():
	sound.play()
	await get_tree().create_timer(0.2).timeout
	var Bullet = bullet.new()
	Bullet.texture = bullet_text
	get_parent().add_child(Bullet)
	Bullet.global_position = global_position + Vector2(size.x / 2, 0)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	
	if event.is_action_pressed("esc"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
