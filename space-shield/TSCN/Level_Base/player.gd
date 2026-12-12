extends TextureRect

@onready var mouse = $"../Mouse"
@onready var ship = $"."
@export var bullet_text: Texture2D
var sound := AudioStreamPlayer.new()

var timer = Timer.new()

const bullet = preload("res://bullet.gd")
var shoot_delay = 1




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	timer.wait_time = shoot_delay
	timer.autostart = true
	timer.timeout.connect(shoot)
	add_child(timer)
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
	else:
		timer.stop()
	
	mouse.visible = false
	ship.visible = true
	
	if Global.PlayerIsHit == true:
		ship.visible = false
		mouse.visible = true
		timer.stop()
		var min_y = view.position.y
		var max_y = view.end.y - mouse.size.y
	
		mouse.position.x = clamp(get_global_mouse_position().x, min_x, max_x) - 20
		mouse.position.y = clamp(get_global_mouse_position().y, min_y, max_y)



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
