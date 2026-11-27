extends CharacterBody2D

# Constants
const RADIUS: float = 26.5  # Player radius in pixels (53px diameter)
const PLAYER_DIAMETER: float = 53.0  # Raum 800 / 15
const BOOST_FORCE: float = 1000.0

# Sprite scaling (adjust based on original sprite size)
# Original sprite size / desired size = scale factor
# If 1024×1024 original: 53 / 1024 = 0.0518
# If 512×512 original: 53 / 512 = 0.1035
# If 256×256 original: 53 / 256 = 0.207
const SPRITE_SCALE: float = 0.0518  # Adjust if sprites appear wrong

# Physics properties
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
var player_type: String = "arrow"  # Sprite-Typ: arrow, car, starship, bicycle
var is_active: bool = true
var current_room: String = "center"

# Collision shape
var collision_shape: CollisionShape2D

# Sprite
var sprite_2d: Sprite2D

func _ready() -> void:
	# Create collision shape
	collision_shape = CollisionShape2D.new()
	var circle_shape = CircleShape2D.new()
	circle_shape.radius = RADIUS
	collision_shape.shape = circle_shape
	add_child(collision_shape)
	
	# Create sprite
	sprite_2d = Sprite2D.new()
	# Map player_type to actual sprite filenames (capitalized)
	var sprite_map = {
		"arrow": "Arrow",
		"car": "Car",
		"starship": "Starship",
		"bicycle": "Bycicle"  # Note: file has typo "Bycicle" not "Bicycle"
	}
	var sprite_filename = sprite_map.get(player_type, "Arrow")
	var sprite_path = "res://assets/sprites/%s.png" % sprite_filename
	sprite_2d.texture = load(sprite_path)
	sprite_2d.centered = true
	sprite_2d.scale = Vector2(SPRITE_SCALE, SPRITE_SCALE)  # Use constant for easy adjustment
	add_child(sprite_2d)
	
	# Set z-index for rendering
	z_index = 1
	
	# Set default attributes if not set
	if attributes == null:
		attributes = preload("res://scripts/player_attributes.gd").new()
	
	# DEBUG OUTPUT
	print("=== PLAYER DEBUG ===")
	print("Player spawned at: ", position)
	print("Sprite loaded: ", sprite_2d.texture)
	print("Sprite scale: ", sprite_2d.scale)
	print("Player z_index: ", z_index)
	print("Player name: ", name)
	print("Player %d (Team %d) initialized at %s with sprite: %s" % [player_number, team_id, position, player_type])

func update_input(input_vec: Vector2, boosting: bool) -> void:
	input_vector = input_vec.normalized()
	is_boosting = boosting

func update_physics(delta: float) -> void:
	# 1. Calculate target velocity based on input
	var target_velocity = input_vector * attributes.arrow_speed
	
	# 2. Smooth acceleration toward target velocity
	player_velocity = player_velocity.lerp(target_velocity, attributes.acceleration * delta)
	
	# 3. Apply friction when no input
	if input_vector.length() == 0:
		player_velocity *= attributes.friction
	
	# 4. Update position
	position += player_velocity * delta
	
	# 5. Rotate to face ball
	if ball != null:
		var angle_to_ball = atan2(ball.position.y - position.y, ball.position.x - position.x)
		rotation = angle_to_ball
	
	# 6. Clamp to room bounds
	clamp_to_room()

func apply_collision_response(ball_obj) -> void:
	# Calculate collision normal
	var diff = ball_obj.position - position
	if diff.length() == 0:
		return  # Avoid zero-length vector
	
	var normal = diff.normalized()
	
	# Calculate player momentum factor based on attributes
	var player_mass_factor = 1.0 / attributes.mass
	var player_impact = player_velocity * player_mass_factor
	
	# Boost effect
	if is_boosting:
		player_impact *= (BOOST_FORCE / attributes.arrow_speed)
	
	# Calculate momentum transfer with hardness factor
	var momentum = player_impact * attributes.mass * (0.5 * attributes.hardness)
	
	# Apply momentum to ball
	ball_obj.ball_velocity += momentum
	
	# Reflect ball velocity
	ball_obj.ball_velocity = ball_obj.ball_velocity.reflect(normal)
	
	# Clamp ball to max speed
	if ball_obj.ball_velocity.length() > 600:  # Ball.MAX_SPEED
		ball_obj.ball_velocity = ball_obj.ball_velocity.normalized() * 600
	
	# Separate ball from player to prevent sticking
	var separation = normal * (ball_obj.radius + radius + 5)
	ball_obj.position = position + separation

func clamp_to_room() -> void:
	if room_manager == null:
		return
	
	var bounds = room_manager.get_room_bounds()
	position.x = clamp(position.x, bounds.position.x + radius, bounds.position.x + bounds.size.x - radius)
	position.y = clamp(position.y, bounds.position.y + radius, bounds.position.y + bounds.size.y - radius)

func reset_position(spawn_pos: Vector2) -> void:
	position = spawn_pos
	player_velocity = Vector2.ZERO
	is_boosting = false
	input_vector = Vector2.ZERO
