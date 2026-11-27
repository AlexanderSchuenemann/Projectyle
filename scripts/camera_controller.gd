extends Camera2D

# Camera properties
var ball
var room_manager
var lerp_factor: float = 0.1
var camera_offset: Vector2 = Vector2(0, 0)

# Smoothing
var current_position: Vector2 = Vector2(400, 300)
var desired_position: Vector2 = Vector2(400, 300)

# Signals
signal camera_moved(position: Vector2)

func _ready() -> void:
	# Set initial camera properties
	global_position = current_position
	zoom = Vector2(1.0, 1.0)
	enabled = true
	
	# Initialize camera position to ball if available
	if ball != null:
		current_position = ball.global_position
		desired_position = ball.global_position
		global_position = current_position
		print("CameraController: Initialized to ball at ", ball.global_position)
	
	print("CameraController: Ready!")

func _process(_delta: float) -> void:
	# Update is handled by GameManager
	pass

func update_camera(_delta: float) -> void:
	if ball == null:
		return
	
	# 1. Set desired position to ball position
	desired_position = ball.position + camera_offset
	
	# 2. Smooth follow using Lerp
	current_position = current_position.lerp(desired_position, lerp_factor)
	
	# 3. Update camera global position
	global_position = current_position
	
	# 4. Keep camera focused on current room
	clamp_to_room()
	
	emit_signal("camera_moved", global_position)

func clamp_to_room() -> void:
	if room_manager == null:
		return
	
	var bounds = room_manager.get_room_bounds()
	var room_center = bounds.get_center()
	var margin = Vector2(400, 400)  # Half viewport size (800x800 → 400x400 margin)
	
	# Clamp camera position to room bounds
	global_position.x = clamp(global_position.x, 
		room_center.x - margin.x, 
		room_center.x + margin.x)
	global_position.y = clamp(global_position.y, 
		room_center.y - margin.y, 
		room_center.y + margin.y)
