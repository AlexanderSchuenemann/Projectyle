extends CharacterBody2D

# Constants
const RADIUS: float = 13.0  # Ball radius in pixels (26px diameter, half of player)
const BALL_DIAMETER: float = 26.0  # Half of player (53 / 2)
const FRICTION: float = 0.98
const ELASTICITY: float = 0.85
const MAX_SPEED: float = 600.0
const DAMPING: float = 0.02

# Sprite scaling (adjust based on original sprite size)
# If 512×512 original: 26 / 512 = 0.0508
# If 256×256 original: 26 / 256 = 0.1016
# If 128×128 original: 26 / 128 = 0.203
const SPRITE_SCALE: float = 0.0508  # Adjust if sprite appears wrong

# Physics properties
var ball_velocity: Vector2 = Vector2.ZERO
var radius: float = RADIUS

# State
var is_in_goal: bool = false
var current_room: String = "center"

# References
var room_manager
var player_manager

# Collision shape
var collision_shape: CollisionShape2D

# Sprite
var sprite_2d: Sprite2D

# Signals
signal goal_scored(goal_zone: String, team_id: int)

func _ready() -> void:
	# Create collision shape
	collision_shape = CollisionShape2D.new()
	var circle_shape = CircleShape2D.new()
	circle_shape.radius = RADIUS
	collision_shape.shape = circle_shape
	add_child(collision_shape)
	
	# Create sprite
	sprite_2d = Sprite2D.new()
	var sprite_path = "res://assets/sprites/Ball.png"
	sprite_2d.texture = load(sprite_path)
	sprite_2d.centered = true
	sprite_2d.scale = Vector2(SPRITE_SCALE, SPRITE_SCALE)  # Use constant for easy adjustment
	add_child(sprite_2d)
	
	# Set z-index for rendering
	z_index = 2
	
	# Start at center of center room
	position = Vector2(1200, 1200)
	
	# DEBUG OUTPUT
	print("=== BALL DEBUG ===")
	print("Ball spawned at: ", position)
	print("Ball sprite loaded: ", sprite_2d.texture)
	print("Ball sprite scale: ", sprite_2d.scale)
	print("Ball z_index: ", z_index)
	print("Ball initialized at %s (Center room center)" % position)

func update_physics(delta: float) -> void:
	# 1. Apply friction
	ball_velocity *= FRICTION
	
	# 2. Clamp speed to maximum
	if ball_velocity.length() > MAX_SPEED:
		ball_velocity = ball_velocity.normalized() * MAX_SPEED
	
	# 3. Update position
	position += ball_velocity * delta
	
	# 4. Check wall collisions
	check_room_walls()

func check_room_walls() -> void:
	# Get room bounds
	if room_manager == null:
		return
	
	var bounds = room_manager.get_room_bounds()
	var room_min = bounds.position
	var room_max = bounds.position + bounds.size
	
	# Ball radius
	var ball_r = radius
	
	# Bounce off walls with elasticity
	if position.x - ball_r < room_min.x:
		position.x = room_min.x + ball_r
		ball_velocity.x = abs(ball_velocity.x) * ELASTICITY
	if position.x + ball_r > room_max.x:
		position.x = room_max.x - ball_r
		ball_velocity.x = -abs(ball_velocity.x) * ELASTICITY
	
	if position.y - ball_r < room_min.y:
		position.y = room_min.y + ball_r
		ball_velocity.y = abs(ball_velocity.y) * ELASTICITY
	if position.y + ball_r > room_max.y:
		position.y = room_max.y - ball_r
		ball_velocity.y = -abs(ball_velocity.y) * ELASTICITY
	
	# 5. Check player collisions (delegated to PlayerManager)
	# This is handled in PlayerManager.update_player_physics()
	
	# 6. Check goal collisions
	check_goal_collision()

func check_room_walls() -> void:
	if room_manager == null:
		return
	
	var walls = room_manager.get_wall_collisions()
	
	for wall in walls:
		# Simple AABB collision for walls
		var ball_min = position - Vector2(radius, radius)
		var ball_max = position + Vector2(radius, radius)
		var wall_min = wall.position - wall.size / 2
		var wall_max = wall.position + wall.size / 2
		
		# Check if ball overlaps with wall
		if ball_max.x >= wall_min.x and ball_min.x <= wall_max.x and \
		   ball_max.y >= wall_min.y and ball_min.y <= wall_max.y:
			
			# Reflect velocity based on wall normal (only if velocity exists)
			if ball_velocity.length_squared() > 0:
				ball_velocity = ball_velocity.reflect(wall.normal)
				ball_velocity *= ELASTICITY
			
			# Push ball out of wall
			if wall.normal.x != 0:  # Vertical wall
				if position.x < wall.position.x:
					position.x = wall_min.x - radius
				else:
					position.x = wall_max.x + radius
			elif wall.normal.y != 0:  # Horizontal wall
				if position.y < wall.position.y:
					position.y = wall_min.y - radius
				else:
					position.y = wall_max.y + radius

func check_goal_collision() -> void:
	if room_manager == null:
		return
	
	var goals = room_manager.get_goal_zones()
	
	for goal in goals:
		# Check if ball is within goal zone
		var goal_rect = Rect2(goal.position - goal.size / 2, goal.size)
		if goal_rect.has_point(position):
			# Goal scored!
			emit_signal("goal_scored", goal.zone_id, goal.team_defending)
			print("GOAL SCORED! Zone: %s, Team: %d" % [goal.zone_id, goal.team_defending])
			is_in_goal = true

func reset_position() -> void:
	# Reset ball to center of center room (1200, 1200)
	position = Vector2(1200, 1200)
	ball_velocity = Vector2.ZERO
	is_in_goal = false
	current_room = "center"
	print("Ball reset to center room center")

func apply_impulse(impulse: Vector2) -> void:
	ball_velocity += impulse
	if ball_velocity.length() > MAX_SPEED:
		ball_velocity = ball_velocity.normalized() * MAX_SPEED
