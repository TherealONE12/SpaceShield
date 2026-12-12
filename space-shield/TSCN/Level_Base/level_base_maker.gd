extends Node2D
@onready var enemy1 = $Enemy1
@onready var enemy2 = $Enemy2
@onready var enemy3 = $Enemy3
@onready var enemy4 = $Enemy4
@onready var enemy5 = $Enemy5
@onready var player = $"Player"
@onready var sfx = $"SFX"
@onready var music = $"Music"
@onready var nextButton = $Next
@onready var retryButton = $Retry
@onready var blocker = $Player/ColorRect
@onready var gamble = $GAMBLE

var first = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sfx.stream = load("res://MUSIK/WINLOSE/Midi_D_min3.ogg")
	retryButton.visible = false
	nextButton.disabled = false
	nextButton.visible = false
	Global.PlayerIsHit = false
	music.stream = load("res://MUSIK/GAME/Midi_12_Emaj.ogg")
	music.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().get_nodes_in_group("enemy").is_empty() and Global.waveCnt <= 0 and Global.PlayerIsHit == false:
		if first:
			music.stop()
			sfx.play()
			Input.mouse_mode = Input.MOUSE_MODE_CONFINED
			first = false
		
		var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
		
		if not view.position.y - 100 > player.position.y:
			player.position.y -= 8
		
		retryButton.visible = true
		nextButton.disabled = false
		nextButton.visible = true
	
	if get_tree().get_nodes_in_group("enemy").is_empty() and Global.waveCnt != 0:
		Global.isGambling = true
		gamble.visible = true
		get_tree().paused = true
		spawn_n_generate_wave(clamp(randi() % roundi((Global.Level / 2) + 1), 1, 6),5,Global.Level,Global.Level + randi() % Global.Level + 2)
		Global.waveCnt -= 1
		first = true
		if Global.asset1Type == 2 and Global.asset1Active and randi() % 12 < Global.asset1:
			Global.block_active = true
		else:
			Global.block_active = false
		if Global.asset2Type == 2 and Global.asset2Active and randi() % 12 < Global.asset2:
			Global.block_active = true
		else:
			Global.block_active = false
		if Global.asset1Type == 6 and Global.asset1Active and randi() % 36 < Global.asset1:
			Global.asset2 = 11
	
		if Global.asset2Type == 6 and Global.asset2Active and randi() % 36 < Global.asset2:
			Global.asset1 = 11

	
	if Global.PlayerIsHit:
		retryButton.visible = true
		nextButton.disabled = true
		nextButton.visible = true
		if first:
			music.stop()
			sfx.play()
			first = false
	elif Global.waveCnt <= 0 == false:
		retryButton.visible = false
		nextButton.disabled = false
		nextButton.visible = false
	
	if Global.block_active:
		blocker.visible = true
	else:
		blocker.visible = false



func spawn_n_generate_wave(rows: int, collums: int, difficulty: int, maxShips: int = 0):
	var view = get_canvas_transform().affine_inverse() * get_viewport_rect()
	
	collums +=1
	
	var lenght = view.end.x - view.position.x
	var amount = lenght / (collums * 40 + 10) # ALL SHIPS OF THE ENEMY HAVE TO HAVE 40 PIXELS, else...
	amount = roundi(amount)
	# ROWS:
	#-60 Apart!
	
	var offset = - 500
	if maxShips == 0:
		for row in rows:
			offset = -500
			for ship in amount:
				var shipOrNot = randi() % 2
				if shipOrNot == 1:
					spawn_copy(offset,-250 + (row * 60), difficulty)
				offset += 50 * amount
	elif maxShips > 0:
		var ships = 0
		for row in rows:
			offset = -500
			for ship in amount:
				if ships < maxShips:
					var shipOrNot = randi() % 2
					if shipOrNot == 1:
						spawn_copy(offset,-250 + (row * 60), difficulty)
						ships += 1
					offset += 50 * amount

func spawn_copy(offsetx: int, offsety: int, diff: int):
	var shipType = 1
	if diff == 1:
		shipType = 1
	elif diff == 2:
		if randi() % 4 == 1:
			shipType = 2
		else:
			shipType = 1
	elif diff == 3:
		if randi() % 2 == 1:
			shipType = 2
		else:
			shipType = 1
	elif diff == 4:
		if randi() % 2 == 1:
			shipType = 2
		elif randi() % 4 == 1:
			shipType = 3
		else:
			shipType = 1
	elif diff == 5:
		if randi() % 4 == 1:
			shipType = 2
		elif randi() % 2 == 1:
			shipType = 3
		else:
			shipType = 1
	elif diff == 6:
		if randi() % 2 == 1:
			shipType = 3
		elif randi() % 4 == 1:
			shipType = 4
		else:
			shipType = 2
	elif diff == 7:
		if randi() % 2 == 1:
			shipType = 4
		elif randi() % 4 == 1:
			shipType = 3
		else:
			shipType = 2
	elif diff == 8:
		if randi() % 2 == 1:
			shipType = 4
		elif randi() % 4 == 1:
			shipType = 5
		else:
			shipType = 3
	elif diff == 9:
		shipType = 5
	else:
		if randi() % 5 == 1:
			shipType = 5
		elif randi() % 5 == 1:
			shipType = 4
		elif randi() % 5 == 1:
			shipType = 3
		elif randi() % 5 == 1:
			shipType = 2
		else:
			shipType = 1

	var copy
	if shipType == 1:
		copy = enemy1.duplicate()
		enemy1.get_parent().add_child(copy)
	elif shipType == 2:
		copy = enemy2.duplicate()
		enemy2.get_parent().add_child(copy)
	elif shipType == 3:
		copy = enemy3.duplicate()
		enemy3.get_parent().add_child(copy)
	elif shipType == 4:
		copy = enemy4.duplicate()
		enemy4.get_parent().add_child(copy)
	elif shipType == 5:
		copy = enemy5.duplicate()
		enemy5.get_parent().add_child(copy)

	copy.add_to_group("enemy")
	copy.global_position.x = offsetx
	copy.global_position.y = offsety
	





func _on_next_pressed() -> void:
	Global.PlayerIsHit = false
	Global.waveCnt = 2 + randi() % Global.Level
	Global.Level += 1
	get_tree().reload_current_scene()


func _on_home_pressed() -> void:
	music.stop()
	get_tree().change_scene_to_file("res://TSCN/Startscreen/Startscreen.tscn")


func _on_retry_pressed() -> void:
	Global.PlayerIsHit = false
	Global.waveCnt = 2 + randi() % Global.Level
	get_tree().reload_current_scene()
