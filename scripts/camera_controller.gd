extends Camera2D

# Camera properties
var ball
var room_manager
var lerp_factor: float = 0.1

func _ready() -> void:
	global_position = Vector2(1200, 1200)
	zoom = Vector2(1.0, 1.0)
	enabled = true
	
	if ball != null:
		global_position = ball.global_position
		print("Camera initialized at ball: ", global_position)

func update_camera(_delta: float) -> void:
	if ball == null:
		return
	
	# Smooth camera follow toward ball
	var target_pos = ball.position
	global_position = global_position.lerp(target_pos, lerp_factor)
	
	# Clamp to room bounds
	clamp_to_room()
	
	# Debug output every 60 frames
	if Engine.get_physics_frames() % 60 == 0:
		print("Camera: %s | Ball: %s" % [global_position, ball.position])

func clamp_to_room() -> void:
	if room_manager == null:
		return
	
	var bounds = room_manager.get_room_bounds()
	var room_min = bounds.position
	var room_max = bounds.position + bounds.size
	var viewport_half = get_viewport_rect().size / 2
	
	# Clamp camera position to room bounds
	global_position.x = clamp(global_position.x, 
		room_min.x + viewport_half.x, 
		room_max.x - viewport_half.x)
	global_position.y = clamp(global_position.y, 
		room_min.y + viewport_half.y, 
		room_max.y - viewport_half.y)

