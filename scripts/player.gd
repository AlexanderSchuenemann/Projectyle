extends CharacterBody2D

# Constants
const RADIUS: float = 26.5  # Player radius in pixels (53px diameter)
const SPRITE_SCALE: float = 1.0  # TEMPORARY: Full scale for testing

# Physics properties - SLOW MOVEMENT FOR AIR HOCKEY GAMEPLAY
const ARROW_SPEED: float = 150.0        # px/sec (smooth, controllable)
const ACCELERATION: float = 100.0       # px/sec² (smooth lerp)
const MAX_VELOCITY: float = 150.0       # px/sec cap
const FRICTION_FACTOR: float = 0.92     # Apply when no input

var player_velocity: Vector2 = Vector2.ZERO
var radius: float = RADIUS

# Input
var input_vector: Vector2 = Vector2.ZERO
var is_boosting: bool = false

# Attributes
var attributes

# References
var ball
var room_manager

# Team and player info
var team_id: int = 1
var player_number: int = 1
var player_type: String = "arrow"
var is_active: bool = true

# Collision shape and sprite
var collision_shape: CollisionShape2D
var sprite_2d: Sprite2D

func _ready() -> void:
	print("Player %d _ready() called at position %s" % [player_number, position])
	
	collision_shape = CollisionShape2D.new()
	var circle_shape = CircleShape2D.new()
	circle_shape.radius = RADIUS
	collision_shape.shape = circle_shape
	add_child(collision_shape)
	
	sprite_2d = Sprite2D.new()
	var sprite_map = {
		"arrow": "Arrow",
		"car": "Car",
		"starship": "Starship",
		"bicycle": "Bycicle"
	}
	var sprite_filename = sprite_map.get(player_type, "Arrow")
	var sprite_path = "res://assets/sprites/%s.png" % sprite_filename
	sprite_2d.texture = load(sprite_path)
	sprite_2d.centered = true
	sprite_2d.scale = Vector2(SPRITE_SCALE, SPRITE_SCALE)
	add_child(sprite_2d)
	
	z_index = 1
	visible = true
	
	if attributes == null:
		attributes = preload("res://scripts/player_attributes.gd").new()
	
	print("✓ Player %d initialized: sprite=%s, visible=%s, in_tree=%s" % [
		player_number, sprite_2d.texture != null, visible, is_inside_tree()
	])

func update_input(input_vec: Vector2, boosting: bool) -> void:
	input_vector = input_vec.normalized()
	is_boosting = boosting

func update_physics(delta: float) -> void:
	# Calculate target velocity based on input
	var target_velocity = input_vector * ARROW_SPEED
	
	# Smooth acceleration toward target velocity
	player_velocity = player_velocity.lerp(target_velocity, ACCELERATION * delta)
	
	# Apply friction when no input
	if input_vector.length() == 0:
		player_velocity *= FRICTION_FACTOR
	
	# Cap maximum velocity
	if player_velocity.length() > MAX_VELOCITY:
		player_velocity = player_velocity.normalized() * MAX_VELOCITY
	
	# Apply boost (+50% speed)
	if is_boosting and input_vector.length() > 0:
		player_velocity *= 1.5
	
	# Update position
	position += player_velocity * delta
	
	# Check room boundaries
	check_room_boundaries()
	
	# Rotate player to look at ball
	if ball != null:
		look_at(ball.position)

func check_room_boundaries() -> void:
	if room_manager == null:
		return
	
	var bounds = room_manager.get_room_bounds()
	var room_min = bounds.position
	var room_max = bounds.position + bounds.size
	
	# Keep player within room boundaries with slight bounce
	if position.x - radius < room_min.x:
		position.x = room_min.x + radius
		player_velocity.x *= -0.5
	if position.x + radius > room_max.x:
		position.x = room_max.x - radius
		player_velocity.x *= -0.5
	
	if position.y - radius < room_min.y:
		position.y = room_min.y + radius
		player_velocity.y *= -0.5
	if position.y + radius > room_max.y:
		position.y = room_max.y - radius
		player_velocity.y *= -0.5

func apply_collision_response(ball_obj) -> void:
	var diff = ball_obj.position - position
	if diff.length_squared() < 0.0001:
		return
	
	var normal = diff.normalized()
	var player_mass_factor = 1.0 / attributes.mass
	var player_impact = player_velocity * player_mass_factor
	
	if is_boosting:
		player_impact *= 1.5
	
	var momentum = player_impact * attributes.mass * (0.5 * attributes.hardness)
	ball_obj.ball_velocity += momentum
	ball_obj.ball_velocity = ball_obj.ball_velocity.reflect(normal)
	
	if ball_obj.ball_velocity.length() > 600:
		ball_obj.ball_velocity = ball_obj.ball_velocity.normalized() * 600
	
	var separation = normal * (ball_obj.radius + radius + 5)
	ball_obj.position = position + separation

func reset_position(spawn_pos: Vector2) -> void:
	position = spawn_pos
	player_velocity = Vector2.ZERO
	is_boosting = false
	input_vector = Vector2.ZERO

