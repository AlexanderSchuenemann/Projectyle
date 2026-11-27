extends Node

# Player array and configuration
var players: Array = []
var player_count: int = 3  # Only 3 players: 1 player-controlled + 2 AI (later)

# References
var ball
var room_manager

# Player spawn positions (3 Players in Center-Room at 1200×1200)
# Center-Room center: (1200, 1200)
# Raum-Größe: 1200×1200, also +/- 600 von Mitte
var spawn_positions: Dictionary = {
	1: Vector2(1200, 900),    # Player 1 (PLAYER-CONTROLLED) - top
	2: Vector2(1500, 1200),   # Player 2 (AI later) - right
	3: Vector2(900, 1200),    # Player 3 (AI later) - left
}

func _ready() -> void:
	print("PlayerManager: Initializing...")
	spawn_players()
	print("PlayerManager: Ready! Spawned %d players" % players.size())

func _process(_delta: float) -> void:
	# Update is handled by GameManager
	pass

func spawn_players() -> void:
	print("Spawning players...")
	
	# Create 3 players
	for i in range(1, player_count + 1):
		var player = preload("res://scripts/player.gd").new()
		player.name = "Player_%d" % i
		player.player_number = i
		player.team_id = ((i - 1) % 3) + 1  # Teams 1-3
		
		# Set player sprite type based on team and player number
		var sprite_types = ["arrow", "car", "starship", "bicycle"]
		player.player_type = sprite_types[i % sprite_types.size()]
		
		# Set position from spawn positions
		if i in spawn_positions:
			player.position = spawn_positions[i]
		else:
			player.position = Vector2(400, 300)  # Default to center
		
		# Create attributes based on team
		player.attributes = _create_player_attributes(player.team_id)
		
		# Set references BEFORE add_child
		player.ball = ball
		player.room_manager = room_manager
		
		# Add to scene - this triggers _ready()
		add_child(player)
		players.append(player)
		
		print("✓ Spawned Player %d (Team %d, Type: %s) at %s" % [i, player.team_id, player.player_type, player.position])

func update_input(_delta: float) -> void:
	# ONLY Player 0 is player-controlled via keyboard
	# Players 1 & 2 are AI-controlled (idle for now)
	
	if players.is_empty():
		return
	
	# Player 0: Keyboard input
	var player_0 = players[0]
	var input_x = 0.0
	if Input.is_action_pressed("ui_left"):
		input_x -= 1.0
	if Input.is_action_pressed("ui_right"):
		input_x += 1.0
	
	var input_y = 0.0
	if Input.is_action_pressed("ui_up"):
		input_y -= 1.0
	if Input.is_action_pressed("ui_down"):
		input_y += 1.0
	
	var input_vector = Vector2(input_x, input_y).normalized()
	var is_boosting = Input.is_action_pressed("ui_accept")
	
	if input_vector.length() > 0:
		print("Player Input: %s (boost: %s)" % [input_vector, is_boosting])
	
	player_0.update_input(input_vector, is_boosting)
	
	# Players 1 & 2: AI input (idle for now - no movement)
	if players.size() > 1:
		players[1].update_input(Vector2.ZERO, false)
	if players.size() > 2:
		players[2].update_input(Vector2.ZERO, false)

func update_player_physics(delta: float) -> void:
	for player in players:
		if player.is_active:
			player.update_physics(delta)
			
			# Check collision with ball
			var distance = player.position.distance_to(ball.position)
			if distance < (player.radius + ball.radius):
				player.apply_collision_response(ball)

func reset_positions() -> void:
	for i in range(players.size()):
		if i + 1 in spawn_positions:
			players[i].reset_position(spawn_positions[i + 1])
		else:
			players[i].reset_position(Vector2(400, 300))

func _create_player_attributes(team_id: int):
	# Create different attributes based on team
	# This can be expanded for different player classes
	match team_id:
		1:  # Team 1 - Strikers (fast, light)
			return preload("res://scripts/player_attributes.gd").new(0.7, 500, 0.90, 0.95, 450)
		2:  # Team 2 - Defenders (heavy, stable)
			return preload("res://scripts/player_attributes.gd").new(1.5, 400, 0.98, 0.90, 400)
		3:  # Team 3 - Balanced
			return preload("res://scripts/player_attributes.gd").new(1.0, 400, 0.95, 0.85, 400)
		_:
			return preload("res://scripts/player_attributes.gd").new()
