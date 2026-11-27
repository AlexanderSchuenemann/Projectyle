extends Camera2D

# Camera properties
var ball
var room_manager
var lerp_factor: float = 0.1

func _ready() -> void:
	global_position = Vector2(1800, 1800)  # Center of center room
	zoom = Vector2(1.0, 1.0)
	enabled = true
	
	if ball != null:
		global_position = ball.global_position
		print("Camera initialized at ball: ", ball.global_position)

func update_camera(_delta: float) -> void:
	if ball == null:
		return
	
	# Smooth camera follow toward ball
	var target_pos = ball.position
	global_position = global_position.lerp(target_pos, lerp_factor)
	
	# Optional: Clamp to room bounds (only if room is bigger than viewport)
	# clamp_to_room()

func clamp_to_room() -> void:
	if room_manager == null:
		return
	
	var bounds = room_manager.get_room_bounds()
	var room_min = bounds.position
	var room_max = bounds.position + bounds.size
	var viewport_half = get_viewport_rect().size / 2
	
	# Only clamp if room is significantly bigger than viewport
	if bounds.size.x > get_viewport_rect().size.x:
		global_position.x = clamp(global_position.x, 
			room_min.x + viewport_half.x, 
			room_max.x - viewport_half.x)
	
	if bounds.size.y > get_viewport_rect().size.y:
		global_position.y = clamp(global_position.y, 
			room_min.y + viewport_half.y, 
			room_max.y - viewport_half.y)


