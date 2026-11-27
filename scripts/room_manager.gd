extends Node2D

# Constants
const ROOM_SIZE: Vector2 = Vector2(1200, 1200)  # Increased from 800×800
const ROOM_MARGIN: float = 20.0

# Room data
var rooms: Dictionary = {}
var current_room: String = "center"
var active_room

# Room class definition
class Room:
	var name: String
	var position: Vector2
	var size: Vector2 = Vector2(800, 600)
	var goals: Array = []
	var walls: Array = []
	var doors: Array = []
	var floor_area: ColorRect
	var area_2d: Node2D

class Goal:
	var zone_id: String
	var position: Vector2
	var size: Vector2
	var team_defending: int
	var area: Area2D

class Wall:
	var position: Vector2
	var size: Vector2
	var normal: Vector2  # Normal vector for reflection

class Door:
	var from_room: String
	var to_room: String
	var position: Vector2
	var size: Vector2

# Signals
signal room_changed(room_name: String)
signal door_entered(from_room: String, to_room: String)

func _ready() -> void:
	print("RoomManager: Initializing...")
	load_rooms()
	switch_room("center")
	print("RoomManager: Ready! Loaded %d rooms" % rooms.size())

func _process(_delta: float) -> void:
	# Check for room transitions (handled by ball/player managers)
	pass

func load_rooms() -> void:
	print("Loading rooms...")
	
	# Central Room (4 goals) - Center: (1200, 1200)
	var central = _create_room("center", Vector2(1200, 1200))
	central.goals.append(_create_goal("center_top", Vector2(1200, 1220), Vector2(100, 20), 1))
	central.goals.append(_create_goal("center_bottom", Vector2(1200, 2180), Vector2(100, 20), 0))
	central.goals.append(_create_goal("center_left", Vector2(1220, 1200), Vector2(20, 100), 3))
	central.goals.append(_create_goal("center_right", Vector2(2180, 1200), Vector2(20, 100), 2))
	rooms["center"] = central
	print("✓ Central room loaded at (1200, 1200)")
	
	# Top Room - Top: (1200, 0)
	var top = _create_room("top", Vector2(1200, 0))
	top.goals.append(_create_goal("top_goal", Vector2(1200, 20), Vector2(100, 20), 1))
	var top_door = Door.new()
	top_door.from_room = "top"
	top_door.to_room = "center"
	top_door.position = Vector2(1200, 1180)
	top_door.size = Vector2(100, 20)
	top.doors.append(top_door)
	rooms["top"] = top
	print("✓ Top room loaded at (1200, 0)")
	
	# Right Room - Right: (2400, 1200)
	var right = _create_room("right", Vector2(2400, 1200))
	right.goals.append(_create_goal("right_goal", Vector2(3380, 1200), Vector2(20, 100), 2))
	var right_door = Door.new()
	right_door.from_room = "right"
	right_door.to_room = "center"
	right_door.position = Vector2(2420, 1200)
	right_door.size = Vector2(20, 100)
	right.doors.append(right_door)
	rooms["right"] = right
	print("✓ Right room loaded at (2400, 1200)")
	
	# Left Room - Left: (0, 1200)
	var left = _create_room("left", Vector2(0, 1200))
	left.goals.append(_create_goal("left_goal", Vector2(20, 1200), Vector2(20, 100), 3))
	var left_door = Door.new()
	left_door.from_room = "left"
	left_door.to_room = "center"
	left_door.position = Vector2(980, 1200)
	left_door.size = Vector2(20, 100)
	left.doors.append(left_door)
	rooms["left"] = left
	print("✓ Left room loaded at (0, 1200)")
	
	# Bottom Room - Bottom: (1200, 2400)
	var bottom = _create_room("bottom", Vector2(1200, 2400))
	bottom.goals.append(_create_goal("bottom_goal", Vector2(1200, 2420), Vector2(100, 20), 0))
	var bottom_door = Door.new()
	bottom_door.from_room = "bottom"
	bottom_door.to_room = "center"
	bottom_door.position = Vector2(1200, 2420)
	bottom_door.size = Vector2(100, 20)
	bottom.doors.append(bottom_door)
	rooms["bottom"] = bottom
	print("✓ Bottom room loaded at (1200, 2400)")
	
	print("All rooms loaded successfully!")

func _create_room(room_name: String, room_position: Vector2):
	var room = Room.new()
	room.name = room_name
	room.position = room_position
	room.size = ROOM_SIZE
	
	# Create visual floor with Grass sprite
	var floor_area = ColorRect.new()
	floor_area.position = room_position
	floor_area.size = ROOM_SIZE
	floor_area.color = Color.DARK_GRAY
	floor_area.z_index = -10  # Background layer
	add_child(floor_area)
	room.floor_area = floor_area
	
	# Add Grass texture sprite
	var grass_sprite = Sprite2D.new()
	grass_sprite.texture = load("res://assets/gamefield/Backgroud Grass.png")
	grass_sprite.centered = true
	grass_sprite.position = room_position + ROOM_SIZE / 2
	grass_sprite.scale = Vector2(1, 1)
	grass_sprite.z_index = -9
	add_child(grass_sprite)
	
	# Create walls (4 sides)
	var walls_data = [
		{"pos": Vector2(room_position.x + ROOM_SIZE.x / 2, room_position.y + ROOM_MARGIN), "size": Vector2(ROOM_SIZE.x, ROOM_MARGIN), "normal": Vector2(0, 1)},  # Top
		{"pos": Vector2(room_position.x + ROOM_SIZE.x / 2, room_position.y + ROOM_SIZE.y - ROOM_MARGIN), "size": Vector2(ROOM_SIZE.x, ROOM_MARGIN), "normal": Vector2(0, -1)},  # Bottom
		{"pos": Vector2(room_position.x + ROOM_MARGIN, room_position.y + ROOM_SIZE.y / 2), "size": Vector2(ROOM_MARGIN, ROOM_SIZE.y), "normal": Vector2(1, 0)},  # Left
		{"pos": Vector2(room_position.x + ROOM_SIZE.x - ROOM_MARGIN, room_position.y + ROOM_SIZE.y / 2), "size": Vector2(ROOM_MARGIN, ROOM_SIZE.y), "normal": Vector2(-1, 0)}  # Right
	]
	
	for wall_data in walls_data:
		var wall = Wall.new()
		wall.position = wall_data["pos"]
		wall.size = wall_data["size"]
		wall.normal = wall_data["normal"]
		room.walls.append(wall)
		
		# Add visual wall
		var wall_rect = ColorRect.new()
		wall_rect.position = wall_data["pos"] - wall_data["size"] / 2
		wall_rect.size = wall_data["size"]
		wall_rect.color = Color.BLACK
		wall_rect.z_index = -5
		add_child(wall_rect)
	
	# Add Walls sprite overlay for center room - REPLACE WITH PROGRAMMATIC GRAPHICS
	if room_name == "center":
		# Draw gray border/walls around room (fully transparent - only structure)
		var walls_rect = ColorRect.new()
		walls_rect.position = room_position
		walls_rect.size = ROOM_SIZE
		walls_rect.color = Color(0.5, 0.5, 0.5, 0.0)  # Fully transparent (alpha 0)
		walls_rect.z_index = 4
		add_child(walls_rect)
		
		# Draw 4 doors with rounded corners (using Circle shapes as visual guides)
		# Top Door
		_add_door_visual(room_position + Vector2(ROOM_SIZE.x / 2, 0), "top")
		# Bottom Door  
		_add_door_visual(room_position + Vector2(ROOM_SIZE.x / 2, ROOM_SIZE.y), "bottom")
		# Left Door
		_add_door_visual(room_position + Vector2(0, ROOM_SIZE.y / 2), "left")
		# Right Door
		_add_door_visual(room_position + Vector2(ROOM_SIZE.x, ROOM_SIZE.y / 2), "right")
	
	return room

func _add_door_visual(door_position: Vector2, direction: String) -> void:
	# Draw visual door markers (open circles at door positions)
	var door_size = 30
	
	var door_marker = ColorRect.new()
	door_marker.size = Vector2(door_size * 2, door_size * 2)
	
	match direction:
		"top":
			door_marker.position = door_position - Vector2(door_size, door_size)
		"bottom":
			door_marker.position = door_position - Vector2(door_size, door_size)
		"left":
			door_marker.position = door_position - Vector2(door_size, door_size)
		"right":
			door_marker.position = door_position - Vector2(door_size, door_size)
	
	door_marker.color = Color(0.3, 0.7, 0.3, 0.6)  # Green semi-transparent for doors
	door_marker.z_index = 3
	add_child(door_marker)
	
	print("Door added at: %s (%s)" % [door_position, direction])

func _create_goal(zone_id: String, goal_position: Vector2, size: Vector2, team: int):
	var goal = Goal.new()
	goal.zone_id = zone_id
	goal.position = goal_position
	goal.size = size
	goal.team_defending = team
	
	# Create Area2D for goal detection
	var area = Area2D.new()
	area.position = goal_position
	area.name = "Goal_" + zone_id
	
	var shape = CollisionShape2D.new()
	var box = RectangleShape2D.new()
	box.size = size
	shape.shape = box
	area.add_child(shape)
	
	add_child(area)
	goal.area = area
	
	return goal

func switch_room(room_name: String) -> void:
	if room_name not in rooms:
		push_error("Room not found: ", room_name)
		return
	
	current_room = room_name
	active_room = rooms[room_name]
	emit_signal("room_changed", room_name)
	print("Switched to room: ", room_name)

func get_active_room():
	return active_room

func get_wall_collisions() -> Array:
	if active_room == null:
		return []
	return active_room.walls

func get_goal_zones() -> Array:
	if active_room == null:
		return []
	return active_room.goals

func get_room_bounds() -> Rect2i:
	if active_room == null:
		return Rect2i(0, 0, 800, 800)
	return Rect2i(int(active_room.position.x), int(active_room.position.y), 
		int(ROOM_SIZE.x), int(ROOM_SIZE.y))

func check_door_collision(check_position: Vector2) -> String:
	if active_room == null:
		return ""
	
	for door in active_room.doors:
		var door_rect = Rect2(door.position - door.size / 2, door.size)
		if door_rect.has_point(check_position):
			emit_signal("door_entered", door.from_room, door.to_room)
			return door.to_room
	
	return ""
