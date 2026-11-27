extends Node

# References to core systems
var room_manager
var player_manager
var ball
var camera_controller

# Game state
var is_game_running: bool = false

# Signals
signal game_started
signal goal_scored(goal_zone: String, scoring_team: int)
signal room_changed(room_name: String)

func _ready() -> void:
	print("=== PROJECTYLE GAME MANAGER ===")
	print("Screen Size: ", get_viewport().get_visible_rect().size)
	
	_initialize_systems()
	_connect_signals()
	
	print("GameManager Ready!")
	emit_signal("game_started")
	is_game_running = true

func _process(delta: float) -> void:
	if not is_game_running:
		return
	
	# Update input
	if player_manager.has_method("update_input"):
		player_manager.update_input(delta)
	
	# Update player physics
	if player_manager.has_method("update_player_physics"):
		player_manager.update_player_physics(delta)
	
	# Update ball physics
	if ball.has_method("update_physics"):
		ball.update_physics(delta)
	
	# Update camera
	if camera_controller.has_method("update_camera"):
		camera_controller.update_camera(delta)

func _initialize_systems() -> void:
	print("Initializing core systems...")
	
	# Create RoomManager
	room_manager = preload("res://scripts/room_manager.gd").new()
	room_manager.name = "RoomManager"
	add_child(room_manager)
	print("✓ RoomManager created")
	
	# Create PlayerManager
	player_manager = preload("res://scripts/player_manager.gd").new()
	player_manager.name = "PlayerManager"
	add_child(player_manager)
	print("✓ PlayerManager created")
	
	# Create Ball
	ball = preload("res://scripts/ball.gd").new()
	ball.name = "Ball"
	add_child(ball)
	print("✓ Ball created")
	
	# Create CameraController
	camera_controller = preload("res://scripts/camera_controller.gd").new()
	camera_controller.name = "CameraController"
	add_child(camera_controller)
	print("✓ CameraController created")
	
	# Give references to each system
	player_manager.ball = ball
	player_manager.room_manager = room_manager
	ball.room_manager = room_manager
	ball.player_manager = player_manager
	camera_controller.ball = ball
	camera_controller.room_manager = room_manager

func _connect_signals() -> void:
	print("Connecting signals...")
	
	# Connect room manager signals
	if room_manager.room_changed.connect(_on_room_changed) != OK:
		push_error("Failed to connect room_changed signal")
	
	# Connect ball signals
	if ball.goal_scored.connect(_on_goal_scored) != OK:
		push_error("Failed to connect goal_scored signal")
	
	print("✓ All signals connected")

func _on_room_changed(room_name: String) -> void:
	print("Room changed to: ", room_name)
	emit_signal("room_changed", room_name)

func _on_goal_scored(goal_zone: String, scoring_team: int) -> void:
	print("GOAL! Zone: %s, Team: %d" % [goal_zone, scoring_team])
	emit_signal("goal_scored", goal_zone, scoring_team)
	
	# Reset ball position after goal
	if ball.has_method("reset_position"):
		ball.reset_position()
	
	# Reset player positions
	if player_manager.has_method("reset_positions"):
		player_manager.reset_positions()

