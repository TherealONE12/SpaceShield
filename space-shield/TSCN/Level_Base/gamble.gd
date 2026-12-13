extends CanvasLayer

@onready var pic1 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer/Draw1
@onready var pic2 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Draw2
@onready var pic3 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer3/Draw3
@onready var currentMarker1 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer/Current
@onready var currentMarker2 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Current
@onready var currentMarker3 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer3/Current
@onready var goButton = $Control/CenterContainer/VBoxContainer/TextureButton
@onready var goLabel  = $Control/CenterContainer/VBoxContainer/TextureButton/VBoxContainer/Label
@onready var node = $".."
@onready var choose1 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer/Choose
@onready var choose2 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Choose
@onready var choose3 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer3/Choose
@onready var labelExplain1 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer/Label
@onready var labelExplain2 = $Control/CenterContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Label4

var first = true
var done_gambling = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true
	choose3.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if first:
		pic3.texture = load("res://PIC/GAMBLE/card_clubs_J.png")
		for lol in 2:
			var seed = randi() % 8
			if seed == 1:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_bigger_missel.png")
					labelExplain1.text = "A Bigger Missel!"
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_bigger_missel.png")
					labelExplain2.text = "A Bigger Missel!"
			elif seed == 2:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_block.png")
					labelExplain1.text = "Block 1 enemy Laser"
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_block.png")
					labelExplain2.text = "Block 1 enemy Laser"
			elif seed == 3:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_brighter_shoots.png")
					labelExplain1.text = "Make your Lasers more wide"
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_brighter_shoots.png")
					labelExplain2.text = "Make your Lasers more wide"
			elif seed == 4:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_doble_shoot.png")
					labelExplain1.text = "Shoot 2 times"
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_doble_shoot.png")
					labelExplain2.text = "Shoot 2 times"
			elif seed == 5:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_faster_shoot.png")
					labelExplain1.text = "Shoot faster"
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_faster_shoot.png")
					labelExplain2.text = "Shoot faster"
			elif seed == 6:
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_gamble.png")
					labelExplain1.text = "Go Gambling! If it hits, all your other cards get boosted to 11!"
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_gamble.png")
					labelExplain2.text = "Go Gambling! If it hits, all your other cards get boosted to 11!"
			else:
				seed = 7
				if lol == 0:
					pic1.texture = load("res://PIC/GAMBLE/card_speed.png")
					labelExplain1.text = "Faster Bullets"
				elif lol == 1:
					pic2.texture = load("res://PIC/GAMBLE/card_speed.png")
					labelExplain2.text = "Faster Bullets"
			if lol == 0:
				Global.asset1Type = seed
			elif lol == 1:
				Global.asset2Type = seed
		currentMarker1.text = "1"
		currentMarker2.text = "1"
		currentMarker3.text = "1"
		first = false
		
	var sum = 0
	if choose1.button_pressed:
		sum += currentMarker1.text.to_int()
	
	if choose2.button_pressed:
		sum += currentMarker2.text.to_int()
	
	sum += currentMarker3.text.to_int()
	
	goLabel.text = str(sum, "/ 11")
	
	if sum != 11:
		goButton.disabled = true
	else:
		goButton.disabled = false
	
	if done_gambling:
		done_gambling = false
		first = true
		Global.isGambling = false
		Global.asset1 = currentMarker1.text.to_int()
		Global.asset2 = currentMarker2.text.to_int()
		if choose1.button_pressed:
			Global.asset1Active = true
		else:
			Global.asset1Active = false
		if choose2.button_pressed:
			Global.asset2Active = true
		else:
			Global.asset2Active = false
		get_tree().paused = false
		visible = false





func _on_up_pressed1() -> void:
	currentMarker1.text = str(clamp(currentMarker1.text.to_int() + 1, 1,11))


func _on_down_pressed1() -> void:
	currentMarker1.text = str(clamp(currentMarker1.text.to_int() - 1, 1,11))


func _on_choose_pressed() -> void:
	pass


func _on_up_pressed() -> void:
	currentMarker2.text = str(clamp(currentMarker2.text.to_int() + 1, 1,11))


func _on_down_pressed2() -> void:
	currentMarker2.text = str(clamp(currentMarker2.text.to_int() - 1, 1,11))


func _on_choose_pressed2() -> void:
	pass # Replace with function body.


func _on_up_pressed3() -> void:
	currentMarker3.text = str(clamp(currentMarker3.text.to_int() + 1, 1,11))


func _on_down_pressed3() -> void:
	currentMarker3.text = str(clamp(currentMarker3.text.to_int() - 1, 1,11))


func _on_choose_pressed3() -> void:
	pass # Replace with function body.


func _on_continue_button_pressed() -> void:
	done_gambling = true
