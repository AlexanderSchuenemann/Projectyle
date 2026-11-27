extends CharacterBody2D

# Constants
const RADIUS: float = 13.0  # Ball radius in pixels (26px diameter, half of player)
const BALL_DIAMETER: float = 26.0  # Half of player (53 / 2)
const FRICTION: float = 0.98
const ELASTICITY: float = 0.85
const MAX_SPEED: float = 600.0
const DAMPING: float = 0.02

# Sprite scaling (adjust based on original sprite size)
# RADIUS = 13 pixels (26px diameter) for Ball
# RADIUS = 26.5 pixels (53px diameter) for Player
# Empirically adjusted: sprites at 1.0 are WAY too big
const SPRITE_SCALE: float = 0.1  # Scaled down 10x from full size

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
	print("Ball _ready() called at position %s" % position)
	
	collision_shape = CollisionShape2D.new()
	var circle_shape = CircleShape2D.new()
	circle_shape.radius = RADIUS
	collision_shape.shape = circle_shape
	add_child(collision_shape)
	
	sprite_2d = Sprite2D.new()
	var sprite_path = "res://assets/sprites/Ball.png"
	sprite_2d.texture = load(sprite_path)
	sprite_2d.centered = true
	sprite_2d.scale = Vector2(SPRITE_SCALE, SPRITE_SCALE)
	add_child(sprite_2d)
	
	z_index = 2
	position = Vector2(1800, 1800)  # Center of center room (1200+600, 1200+600)
	visible = true
	
	print("✓ Ball initialized: sprite=%s, visible=%s, in_tree=%s, pos=%s" % [
		sprite_2d.texture != null, visible, is_inside_tree(), position
	])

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

func check_goal_collision() -> void:
	if room_manager == null:
		return
	
	var goals = room_manager.get_goal_zones()
	var was_in_goal = is_in_goal
	var currently_in_goal = false
	
	for goal in goals:
		# Check if ball is within goal zone
		var goal_rect = Rect2(goal.position - goal.size / 2, goal.size)
		if goal_rect.has_point(position):
			currently_in_goal = true
			# Only register goal ONCE when entering the goal zone
			if not was_in_goal:
				emit_signal("goal_scored", goal.zone_id, goal.team_defending)
				print("GOAL SCORED! Zone: %s, Team: %d" % [goal.zone_id, goal.team_defending])
			break  # Only one goal at a time
	
	is_in_goal = currently_in_goal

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
