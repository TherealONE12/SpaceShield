extends Node2D

@onready var mouse = $Mouse
@onready var audio = $AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio.stream = load("res://MUSIK/GUI/Midi_11_Emaj.ogg")
	audio.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
	
	var min_x = view.position.x
	var max_x = view.end.x - mouse.size.x
	var min_y = view.position.y
	var max_y = view.end.y - mouse.size.y
	
	mouse.position.x = clamp(get_global_mouse_position().x, min_x, max_x) - 20
	mouse.position.y = clamp(get_global_mouse_position().y, min_y, max_y)


func _on_play_btn_pressed() -> void:
	audio.stop()
	get_tree().change_scene_to_file("res://TSCN/Level_Base/Level_Base.tscn")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	
	if event.is_action_pressed("esc"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE




func _on_exit_btn_pressed() -> void:
	get_tree().quit()
