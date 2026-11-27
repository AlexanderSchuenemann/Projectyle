## Ball Script Template
## Copy this to scripts/ball.gd and customize

extends CharacterBody2D

@export var speed = 400.0
@export var bounce_dampening = 0.95

var direction = Vector2.ZERO

func _ready():
	print("Ball initialized")

func _physics_process(delta):
	# Apply velocity
	velocity = direction * speed
	move_and_slide()
	
	# Check for screen boundaries and bounce
	_check_bounds()

func _check_bounds():
	var screen_size = get_viewport().get_visible_rect().size
	
	if position.x < 0 or position.x > screen_size.x:
		direction.x *= -1
	if position.y < 0 or position.y > screen_size.y:
		direction.y *= -1

func set_direction(new_direction: Vector2):
	direction = new_direction.normalized()

func bounce(normal: Vector2):
	direction = direction.bounce(normal) * bounce_dampening


## Paddle Script Template  
## Copy this to scripts/paddle.gd and customize

extends CharacterBody2D

@export var speed = 500.0

func _ready():
	print("Paddle initialized")

func _physics_process(delta):
	var input_vector = Input.get_axis("ui_left", "ui_right")
	velocity.x = input_vector * speed
	velocity.y = 0
	move_and_slide()

func _input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_SPACE:
			print("Launch ball!")
			# TODO: Launch ball from paddle


## Block Script Template
## Copy this to scripts/block.gd and customize

extends StaticBody2D

@export var points = 10
var game_manager

signal block_destroyed

func _ready():
	game_manager = get_tree().root.get_child(0)  # Get main scene

func _on_area_entered(area):
	if area.is_in_group("ball"):
		game_manager.score += points
		block_destroyed.emit()
		queue_free()
