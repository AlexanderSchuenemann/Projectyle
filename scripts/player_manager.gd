extends Node

# Player array and configuration
var players: Array = []
var player_count: int = 5

# References
var ball
var room_manager

# Player spawn positions (5 Players in Center-Room at 1200×1200)
# Center-Room center: (1200, 1200)
# Raum-Größe: 1200×1200, also +/- 600 von Mitte
var spawn_positions: Dictionary = {
	1: Vector2(1200, 900),    # Team 1 (top, 300px above center)
	2: Vector2(1500, 1200),   # Team 2 (right, 300px right of center)
	3: Vector2(900, 1200),    # Team 3 (left, 300px left of center)
	4: Vector2(1200, 1500),   # Player 4 (bottom, 300px below center)
	5: Vector2(1200, 1200)    # Player 5 (center, middle)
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
	
	# Create 5 players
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
		
		# Set references
		player.ball = ball
		player.room_manager = room_manager
		
		# Add to scene
		add_child(player)
		players.append(player)
		
		print("✓ Spawned Player %d (Team %d, Type: %s) at %s" % [i, player.team_id, player.player_type, player.position])

func update_input(_delta: float) -> void:
	# Read input for each player (only use built-in arrow keys + space for now)
	# Player 1: Arrow Keys Up/Down/Left/Right, Space
	# Players 2 & 3: Same for now (will add custom controls later)
	
	for i in range(players.size()):
		var player = players[i]
		if not player.is_active:
			continue
		
		# Get input vector from arrow keys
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
		
		# Check for boost
		var is_boosting = Input.is_action_pressed("ui_accept")
		
		# Update player input
		player.update_input(input_vector, is_boosting)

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
