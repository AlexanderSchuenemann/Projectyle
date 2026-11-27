# PHASE 1 ARCHITECTURE DESIGN - Projectyle

## 1. SYSTEM OVERVIEW DIAGRAM

```
┌─────────────────────────────────────────────────────────────┐
│                      GAME MANAGER                            │
│                   (Orchestrator/Root)                        │
└──────────────────────────┬──────────────────────────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
   ┌─────────────┐  ┌──────────────┐  ┌──────────────┐
   │ ROOM        │  │ PLAYER       │  │ BALL         │
   │ MANAGER     │  │ MANAGER      │  │ SYSTEM       │
   │             │  │              │  │              │
   │ - Load      │  │ - Spawn 3    │  │ - Physics    │
   │   Rooms     │  │   players    │  │ - Collision  │
   │ - Room      │  │ - Input      │  │ - Movement   │
   │   Layout    │  │   handling   │  │ - Scoring    │
   │ - Door      │  │ - Player     │  │   detection  │
   │   collision │  │   state      │  │              │
   └─────────────┘  └──────────────┘  └──────────────┘
        │                  │                  │
        └──────────────────┼──────────────────┘
                           │
                    ┌──────▼──────┐
                    │ CAMERA      │
                    │ CONTROLLER  │
                    │             │
                    │ - Soft      │
                    │   follow    │
                    │ - Lerp(0.1) │
                    └─────────────┘
```

### Signal/Event Flow:

```
Player Input (Arrow Keys, Space)
    ▼
PlayerManager
    ├─► Player.update_input()
    │       ▼
    │   Player.velocity += movement
    │   Player.rotation = look_at(ball)
    │   Player.position += velocity
    │       ▼
    │   BallPhysics.check_collision(player, ball)
    │       ▼
    │   Ball.velocity = collision_response()
    └─► Signal: player_moved(player)

Ball Physics
    ▼
Ball.update()
    ├─ Apply friction: velocity *= 0.98
    ├─ Apply velocity: position += velocity
    ├─ Check wall collisions
    ├─ Check goal collisions → GoalDetector
    └─ Check room transitions → RoomManager

Camera
    ▼
CameraController.update()
    └─ camera_pos = lerp(camera_pos, ball_pos, 0.1)
```

## 2. CLASS STRUCTURE - CORE SYSTEMS

### 2.1 GameManager (Singleton)
```gdscript
class_name GameManager extends Node

# References
var room_manager: RoomManager
var player_manager: PlayerManager
var ball_system: BallSystem
var camera_controller: CameraController
var game_state: GameStateManager

# Lifecycle
func _ready() -> void
func _process(delta: float) -> void

# Initialization
func initialize() -> void
    1. Create RoomManager
    2. Create PlayerManager
    3. Create BallSystem
    4. Create CameraController
    5. Load initial room (central)
    6. Connect all signals

# State Management
func start_game() -> void
func pause_game() -> void
func resume_game() -> void
func end_game() -> void
func reset_game() -> void

# Score Management
func on_goal_scored(goal_zone: String, scoring_team: int) -> void

# Signals
signal game_started
signal game_paused
signal game_resumed
signal game_ended
signal goal_scored(goal_zone: String, team: int)
```

### 2.2 RoomManager (Singleton)
```gdscript
class_name RoomManager extends Node2D

# Room Data Structure
var rooms: Dictionary = {
    "center": Room,      # 4 goals
    "top": Room,         # 1 goal (bottom of room)
    "bottom": Room,      # 2 goals (bottom-left, bottom-right)
    "left": Room,        # 1 goal (right of room)
    "right": Room        # 1 goal (left of room)
}

var current_room: String = "center"
var active_room: Room

# Room Configuration
class Room:
    var name: String
    var position: Vector2
    var size: Vector2 = Vector2(800, 600)
    var goals: Array[Goal] = []
    var walls: Array[Wall] = []
    var doors: Array[Door] = []
    var floor: Node2D

class Goal:
    var zone_id: String          # "center_top", "center_right", etc.
    var position: Vector2
    var size: Vector2            # Usually 100x20
    var team_defending: int      # 1, 2, or 3
    var area: Area2D             # For detection

class Door:
    var from_room: String
    var to_room: String
    var position: Vector2
    var size: Vector2            # Usually 100x20

# Main Methods
func _ready() -> void
func _process(delta: float) -> void
func load_rooms() -> void
func switch_room(room_name: String) -> void
func check_door_collision(ball: Ball) -> void
func get_active_room() -> Room
func get_wall_collisions() -> Array[Wall]
func get_goal_zones() -> Array[Goal]

# Signals
signal room_changed(room_name: String)
signal door_entered(from_room: String, to_room: String)
signal door_exited(room_name: String)
```

### 2.3 PlayerManager (Singleton)
```gdscript
class_name PlayerManager extends Node

# Player Array
var players: Array[Player] = []
var player_count: int = 3

# Player Configuration
class Player extends CharacterBody2D:
    var player_id: int           # 1, 2, 3
    var team_id: int             # 1, 2, 3 (same as player_id in Phase 1)
    var position: Vector2
    var velocity: Vector2 = Vector2.ZERO
    var rotation: float = 0.0
    
    # Input
    var input_vector: Vector2 = Vector2.ZERO
    var is_boosting: bool = false
    
    # Physics
    const MOVE_SPEED: float = 400.0
    const BOOST_FORCE: float = 1000.0
    const DECELERATION: float = 0.95
    
    # References
    var ball: Ball
    var current_room: Room
    var sprite: Sprite2D
    var collision_shape: CollisionShape2D

# Main Methods
func _ready() -> void
func _process(delta: float) -> void

func spawn_players(central_room: Room) -> void
    # Player 1 (Top): position = room_center + (0, -150)
    # Player 2 (Right): position = room_center + (150, 0)
    # Player 3 (Left): position = room_center + (-150, 0)

func update_input(delta: float) -> void
    1. Read arrow keys
    2. Update input_vector
    3. Check for Space (boost)

func update_player_physics(player: Player, delta: float) -> void
    1. Apply input: velocity = input_vector * MOVE_SPEED
    2. Apply boost: if boosting, add impulse toward ball
    3. Apply deceleration: velocity *= DECELERATION
    4. Auto-rotate: rotation = look_at_angle(ball.position)
    5. Update position: position += velocity * delta
    6. Clamp to room bounds

func get_player(player_id: int) -> Player

# Signals
signal player_moved(player_id: int, position: Vector2)
signal player_boosted(player_id: int)
```

### 2.4 BallSystem
```gdscript
class_name Ball extends CharacterBody2D

# Ball Properties
var position: Vector2
var velocity: Vector2 = Vector2.ZERO
var radius: float = 10.0
var max_speed: float = 600.0

# Physics Constants
const FRICTION: float = 0.98        # per frame
const ELASTICITY: float = 0.85      # wall bounces
const DAMPING: float = 0.02         # minimal energy loss

# References
var room_manager: RoomManager
var player_manager: PlayerManager
var sprite: Sprite2D
var collision_shape: CollisionShape2D
var area: Area2D                     # For goal detection

# State
var is_in_goal: bool = false
var current_room: String = "center"

# Main Methods
func _ready() -> void
func _process(delta: float) -> void

func update_physics(delta: float) -> void:
    # 1. Apply friction
    velocity *= FRICTION
    
    # 2. Clamp speed
    if velocity.length() > max_speed:
        velocity = velocity.normalized() * max_speed
    
    # 3. Update position
    position += velocity * delta
    
    # 4. Check room bounds
    check_room_walls()
    
    # 5. Check goal zones
    check_goal_collision()
    
    # 6. Check player collisions
    check_player_collision()

func check_room_walls() -> void
    # For each wall in current room
    # If collision detected:
    #   - Reflect velocity: velocity = velocity.reflect(wall_normal)
    #   - Reduce speed: velocity *= ELASTICITY
    #   - Clamp to room: position = clamp(position, room_min, room_max)

func check_goal_collision() -> void
    # For each goal zone:
    # If ball.position within goal bounds:
    #   - Signal: goal_detected(goal_zone, team)
    #   - Remove ball from play (waiting for reset)

func check_player_collision(player: Player) -> void
    # Distance between ball and player
    var distance = position.distance_to(player.position)
    if distance < (radius + player.radius):
        # Collision detected
        apply_collision_response(player)

func apply_collision_response(player: Player) -> void
    # 1. Calculate collision normal
    var normal = (position - player.position).normalized()
    
    # 2. Add player velocity to ball
    # Ball gains momentum from player's movement + boost
    var player_impact = player.velocity
    if player.is_boosting:
        player_impact *= (player.BOOST_FORCE / player.MOVE_SPEED)
    
    # 3. Update ball velocity (transfer momentum)
    velocity += player_impact * 0.5  # 50% momentum transfer
    
    # 4. Reflect velocity away from player
    velocity = velocity.reflect(normal)
    
    # 5. Clamp to max speed
    if velocity.length() > max_speed:
        velocity = velocity.normalized() * max_speed
    
    # 6. Separate ball from player (avoid sticking)
    position = player.position + normal * (radius + player.radius + 5)

func reset_position() -> void
    # Called after goal scored
    # Reset to center of central room
    position = room_manager.rooms["center"].position + Vector2(400, 300)
    velocity = Vector2.ZERO

# Signals
signal goal_scored(goal_zone: String, team_id: int)
signal room_changed(room_name: String)
```

### 2.5 CameraController
```gdscript
class_name CameraController extends Camera2D

# Camera Properties
var target: Node2D                   # Ball reference
var lerp_factor: float = 0.1
var offset: Vector2 = Vector2(0, 0)

# Smoothing
var current_position: Vector2
var desired_position: Vector2

# Main Methods
func _ready() -> void
func _process(delta: float) -> void

func update_camera(delta: float) -> void:
    # 1. Set desired position to ball position
    desired_position = target.position + offset
    
    # 2. Smooth follow using Lerp
    current_position = current_position.lerp(desired_position, lerp_factor)
    
    # 3. Update camera global position
    global_position = current_position
    
    # 4. Keep camera focused on current room
    clamp_to_room()

func clamp_to_room() -> void:
    # Clamp camera to current room bounds
    # Prevents showing adjacent rooms unless actively transitioning
    var room = room_manager.get_active_room()
    var room_center = room.position + room.size / 2
    var margin = Vector2(400, 300)  # Half viewport
    
    global_position.x = clamp(global_position.x, 
        room_center.x - margin.x, 
        room_center.x + margin.x)
    global_position.y = clamp(global_position.y, 
        room_center.y - margin.y, 
        room_center.y + margin.y)

func follow_ball(ball: Ball) -> void
    target = ball

# Signals
signal camera_moved(position: Vector2)
```

## 3. DATA STRUCTURES

### Room Configuration (Serialization)
```gdscript
# Data format for room setup
class RoomData:
    var name: String
    var grid_position: Vector2  # In room grid (1,0), (0,1), etc.
    var world_position: Vector2 # Actual 2D position in world
    var goals: Array[GoalData]
    var walls: Array[WallData]
    var doors: Array[DoorData]

class GoalData:
    var zone_id: String
    var local_position: Vector2  # Relative to room center
    var size: Vector2
    var defending_team: int

class WallData:
    var local_position: Vector2
    var size: Vector2
    var is_passable: bool  # false = wall, true = door

class DoorData:
    var from_room: String
    var to_room: String
    var position: Vector2
    var size: Vector2

# Central Room Layout
ROOM_CENTER = {
    "name": "center",
    "grid_pos": Vector2(1, 1),
    "world_pos": Vector2(800, 600),
    "goals": [
        {"zone_id": "center_top", "local_pos": (400, 0), "size": (100, 20), "team": 1},
        {"zone_id": "center_right", "local_pos": (800, 300), "size": (20, 100), "team": 2},
        {"zone_id": "center_left", "local_pos": (0, 300), "size": (20, 100), "team": 3},
        {"zone_id": "center_bottom", "local_pos": (400, 600), "size": (100, 20), "team": 0}
    ]
}

# Top Room Layout
ROOM_TOP = {
    "name": "top",
    "grid_pos": Vector2(1, 0),
    "world_pos": Vector2(800, 0),
    "goals": [
        {"zone_id": "top_goal", "local_pos": (400, 0), "size": (100, 20), "team": 1}
    ],
    "doors": [
        {"to_room": "center", "pos": (400, 600), "size": (100, 20)}
    ]
}

# Right Room Layout  
ROOM_RIGHT = {
    "name": "right",
    "grid_pos": Vector2(2, 1),
    "world_pos": Vector2(1600, 600),
    "goals": [
        {"zone_id": "right_goal", "local_pos": (1600, 300), "size": (20, 100), "team": 2}
    ],
    "doors": [
        {"to_room": "center", "pos": (800, 300), "size": (20, 100)}
    ]
}

# Left Room Layout
ROOM_LEFT = {
    "name": "left",
    "grid_pos": Vector2(0, 1),
    "world_pos": Vector2(0, 600),
    "goals": [
        {"zone_id": "left_goal", "local_pos": (0, 300), "size": (20, 100), "team": 3}
    ],
    "doors": [
        {"to_room": "center", "pos": (0, 300), "size": (20, 100)}
    ]
}

# Bottom Room Layout (Special - 2 Goals)
ROOM_BOTTOM = {
    "name": "bottom",
    "grid_pos": Vector2(1, 2),
    "world_pos": Vector2(800, 1200),
    "goals": [
        {"zone_id": "bottom_left", "local_pos": (350, 1200), "size": (100, 20), "team": 0},
        {"zone_id": "bottom_right", "local_pos": (450, 1200), "size": (100, 20), "team": 0}
    ],
    "doors": [
        {"to_room": "center", "pos": (400, 600), "size": (100, 20)}
    ]
}
```

---

**Continue to PHASE1_ARCHITECTURE_PART2.md for Physics Formulas, Implementation Order, and Edge Cases**
