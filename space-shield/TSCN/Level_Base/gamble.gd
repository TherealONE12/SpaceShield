extends CanvasLayer

@onready var pic1 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer/Draw1
@onready var pic2 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Draw2
@onready var pic3 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer3/Draw3
@onready var up1 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer/Up
@onready var up2  = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Up
@onready var up3 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer3/Up
@onready var down1 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer/Down
@onready var down2 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Down
@onready var down3 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer3/Down
@onready var currentMarker1 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer/Current
@onready var currentMarker2 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Current
@onready var currentMarker3 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer3/Current
@onready var goButton = $Control/CenterContainer/VBoxContainer/TextureButton
@onready var goLabel  = $Control/CenterContainer/VBoxContainer/TextureButton/Label
@onready var node = $".."
var first = true
var done_gambling = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if first:
		pic3.texture = load("res://PIC/GAMBLE/card_clubs_J.png")
		for lol in 2:
			var seed = randi() % 8
			if seed == 1:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_bigger_missel.png")
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_bigger_missel.png")
			elif seed == 2:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_block.png")
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_block.png")
			elif seed == 3:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_brighter_shoots.png")
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_brighter_shoots.png")
			elif seed == 4:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_doble_shoot.png")
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_doble_shoot.png")
			elif seed == 5:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_faster_shoot.png")
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_faster_shoot.png")
			elif seed == 6:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_gamble.png")
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_gamble.png")
			else:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_speed.png")
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_speed.png")
		currentMarker1.text = "1"
		currentMarker2.text = "1"
		currentMarker3.text = "1"
		first = false
	
	goLabel.text =  str(currentMarker1.text.to_int() + currentMarker2.text.to_int() + currentMarker3.text.to_int(), "/ 11")
	
	if done_gambling:
		done_gambling = false
		Global.isGambling = false
		get_tree().paused = false
