extends Node2D
@onready var audio = $AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio.stream = load("res://MUSIK/GUI/Midi_11_Emaj.ogg")
	audio.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_btn_pressed() -> void:
	audio.stop()
	get_tree().change_scene_to_file("res://TSCN/Level_Base/Level_Base.tscn")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED
		Input.set_custom_mouse_cursor(load("res://PIC/Mouse/minimap_arrow_a.png"))
	
	if event.is_action_pressed("esc"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE




func _on_exit_btn_pressed() -> void:
	get_tree().quit()
