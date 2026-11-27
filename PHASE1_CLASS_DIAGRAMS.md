# PHASE 1 CLASS DIAGRAMS & DATA STRUCTURES

## 1. CLASS HIERARCHY DIAGRAM

```
┌─────────────────────────────────────────────────────────────────┐
│                           Node (Godot)                           │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │                      GameManager                            │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  - room_manager: RoomManager                               │  │
│  │  - player_manager: PlayerManager                           │  │
│  │  - ball_system: Ball                                        │  │
│  │  - camera_controller: CameraController                      │  │
│  │  - game_state: GameStateManager                             │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  + initialize()                                             │  │
│  │  + _ready()                                                 │  │
│  │  + _process(delta)                                          │  │
│  │  + on_goal_scored(zone, team)                              │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Signals:                                                   │  │
│  │  - game_started, game_paused, game_ended                   │  │
│  │  - goal_scored(zone, team)                                 │  │
│  └────────────────────────────────────────────────────────────┘  │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │                   RoomManager (Node2D)                      │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  - rooms: Dictionary[String, Room]                         │  │
│  │  - current_room: String                                     │  │
│  │  - active_room: Room                                        │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  + _ready()                                                 │  │
│  │  + load_rooms()                                             │  │
│  │  + switch_room(room_name: String)                           │  │
│  │  + check_door_collision(ball: Ball)                         │  │
│  │  + get_active_room() -> Room                                │  │
│  │  + get_wall_collisions() -> Array[Wall]                     │  │
│  │  + get_goal_zones() -> Array[Goal]                          │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Signals:                                                   │  │
│  │  - room_changed(room_name)                                 │  │
│  │  - door_entered(from, to)                                  │  │
│  │  - door_exited(room)                                        │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Inner Classes:                                             │  │
│  │  ┌─────────────────────────────────────────────────────┐   │  │
│  │  │  class Room                                          │   │  │
│  │  │  - name: String                                      │   │  │
│  │  │  - position: Vector2                                 │   │  │
│  │  │  - size: Vector2 = (800, 600)                        │   │  │
│  │  │  - goals: Array[Goal]                                │   │  │
│  │  │  - walls: Array[Wall]                                │   │  │
│  │  │  - doors: Array[Door]                                │   │  │
│  │  │  - floor: Node2D                                     │   │  │
│  │  └─────────────────────────────────────────────────────┘   │  │
│  │  ┌─────────────────────────────────────────────────────┐   │  │
│  │  │  class Goal                                          │   │  │
│  │  │  - zone_id: String                                   │   │  │
│  │  │  - position: Vector2                                 │   │  │
│  │  │  - size: Vector2                                     │   │  │
│  │  │  - team_defending: int (1,2,3)                       │   │  │
│  │  │  - area: Area2D                                      │   │  │
│  │  └─────────────────────────────────────────────────────┘   │  │
│  │  ┌─────────────────────────────────────────────────────┐   │  │
│  │  │  class Door                                          │   │  │
│  │  │  - from_room: String                                 │   │  │
│  │  │  - to_room: String                                   │   │  │
│  │  │  - position: Vector2                                 │   │  │
│  │  │  - size: Vector2                                     │   │  │
│  │  └─────────────────────────────────────────────────────┘   │  │
│  │  ┌─────────────────────────────────────────────────────┐   │  │
│  │  │  class Wall                                          │   │  │
│  │  │  - position: Vector2                                 │   │  │
│  │  │  - size: Vector2                                     │   │  │
│  │  │  - normal: Vector2  (direction)                      │   │  │
│  │  └─────────────────────────────────────────────────────┘   │  │
│  └────────────────────────────────────────────────────────────┘  │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │                 PlayerManager (Node)                        │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  - players: Array[Player]                                  │  │
│  │  - player_count: int = 3                                   │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  + _ready()                                                 │  │
│  │  + _process(delta)                                          │  │
│  │  + spawn_players(central_room: Room)                        │  │
│  │  + update_input(delta)                                      │  │
│  │  + update_player_physics(player, delta)                     │  │
│  │  + get_player(player_id: int) -> Player                     │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Signals:                                                   │  │
│  │  - player_moved(player_id, position)                       │  │
│  │  - player_boosted(player_id)                               │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Inner Class:                                               │  │
│  │  ┌─────────────────────────────────────────────────────┐   │  │
│  │  │  class Player extends CharacterBody2D               │   │  │
│  │  │  ───────────────────────────────────────────────    │   │  │
│  │  │  Properties:                                        │   │  │
│  │  │  - player_id: int (1,2,3)                           │   │  │
│  │  │  - team_id: int (1,2,3)                             │   │  │
│  │  │  - position: Vector2                                │   │  │
│  │  │  - velocity: Vector2                                │   │  │
│  │  │  - rotation: float                                  │   │  │
│  │  │  - input_vector: Vector2                            │   │  │
│  │  │  - is_boosting: bool                                │   │  │
│  │  │  - ball: Ball (reference)                           │   │  │
│  │  │  - current_room: Room                               │   │  │
│  │  │  - sprite: Sprite2D                                 │   │  │
│  │  │  - collision_shape: CollisionShape2D                │   │  │
│  │  │  ───────────────────────────────────────────────    │   │  │
│  │  │  Constants:                                         │   │  │
│  │  │  - MOVE_SPEED = 400 px/sec                          │   │  │
│  │  │  - BOOST_FORCE = 1000 px/sec                        │   │  │
│  │  │  - DECELERATION = 0.95                              │   │  │
│  │  │  - RADIUS = 15 pixels                               │   │  │
│  │  │  ───────────────────────────────────────────────    │   │  │
│  │  │  Methods:                                           │   │  │
│  │  │  + _ready()                                         │   │  │
│  │  │  + _process(delta)                                  │   │  │
│  │  │  + set_ball(ball: Ball)                             │   │  │
│  │  │  + update_input(input_vector, boosting)             │   │  │
│  │  │  + update_physics(delta)                            │   │  │
│  │  │  + rotate_to_ball()                                 │   │  │
│  │  │  + clamp_to_room()                                  │   │  │
│  │  └─────────────────────────────────────────────────────┘   │  │
│  └────────────────────────────────────────────────────────────┘  │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │               Ball (CharacterBody2D)                        │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Properties:                                                │  │
│  │  - position: Vector2                                        │  │
│  │  - velocity: Vector2                                        │  │
│  │  - radius: float = 10                                       │  │
│  │  - max_speed: float = 600                                   │  │
│  │  - is_in_goal: bool                                         │  │
│  │  - current_room: String                                     │  │
│  │  - room_manager: RoomManager (ref)                          │  │
│  │  - player_manager: PlayerManager (ref)                      │  │
│  │  - sprite: Sprite2D                                         │  │
│  │  - collision_shape: CollisionShape2D                        │  │
│  │  - area: Area2D                                             │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Constants:                                                 │  │
│  │  - FRICTION = 0.98                                          │  │
│  │  - ELASTICITY = 0.85                                        │  │
│  │  - DAMPING = 0.02                                           │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Methods:                                                   │  │
│  │  + _ready()                                                 │  │
│  │  + _process(delta)                                          │  │
│  │  + update_physics(delta)                                    │  │
│  │  + check_room_walls()                                       │  │
│  │  + check_goal_collision()                                   │  │
│  │  + check_player_collision(player)                           │  │
│  │  + apply_collision_response(player)                         │  │
│  │  + reset_position()                                         │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Signals:                                                   │  │
│  │  - goal_scored(zone, team)                                 │  │
│  │  - room_changed(room_name)                                 │  │
│  │  - collision_with_player(player_id)                        │  │
│  │  - collision_with_wall()                                    │  │
│  └────────────────────────────────────────────────────────────┘  │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │           CameraController (Camera2D)                       │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Properties:                                                │  │
│  │  - target: Node2D (Ball reference)                          │  │
│  │  - lerp_factor: float = 0.1                                 │  │
│  │  - offset: Vector2 = (0, 0)                                 │  │
│  │  - current_position: Vector2                                │  │
│  │  - desired_position: Vector2                                │  │
│  │  - room_manager: RoomManager (ref)                          │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Methods:                                                   │  │
│  │  + _ready()                                                 │  │
│  │  + _process(delta)                                          │  │
│  │  + update_camera(delta)                                     │  │
│  │  + clamp_to_room()                                          │  │
│  │  + follow_ball(ball: Ball)                                  │  │
│  │  ─────────────────────────────────────────────────────────│  │
│  │  Signals:                                                   │  │
│  │  - camera_moved(position)                                  │  │
│  └────────────────────────────────────────────────────────────┘  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 2. DETAILED DATA STRUCTURES

### Room Configuration Format

```gdscript
# Room Layout Definition (JSON-like structure)

{
    "center": {
        "name": "center",
        "grid_position": Vector2(1, 1),
        "world_position": Vector2(800, 600),
        "size": Vector2(800, 600),
        "background_color": Color(0.2, 0.2, 0.2),
        "goals": [
            {
                "zone_id": "center_top",
                "local_position": Vector2(400, -10),  # Above room
                "size": Vector2(100, 20),
                "team_defending": 1,
                "type": "goal"
            },
            {
                "zone_id": "center_right",
                "local_position": Vector2(810, 300),  # Right of room
                "size": Vector2(20, 100),
                "team_defending": 2,
                "type": "goal"
            },
            {
                "zone_id": "center_left",
                "local_position": Vector2(-10, 300),  # Left of room
                "size": Vector2(20, 100),
                "team_defending": 3,
                "type": "goal"
            },
            {
                "zone_id": "center_bottom",
                "local_position": Vector2(400, 610),  # Below room
                "size": Vector2(100, 20),
                "team_defending": 0,  # Neutral goal
                "type": "goal"
            }
        ],
        "doors": [
            {
                "from": "center",
                "to": "top",
                "position": Vector2(400, 10),  # Top center
                "size": Vector2(100, 20)
            },
            {
                "from": "center",
                "to": "bottom",
                "position": Vector2(400, 590),  # Bottom center
                "size": Vector2(100, 20)
            },
            {
                "from": "center",
                "to": "left",
                "position": Vector2(10, 300),  # Left center
                "size": Vector2(20, 100)
            },
            {
                "from": "center",
                "to": "right",
                "position": Vector2(790, 300),  # Right center
                "size": Vector2(20, 100)
            }
        ],
        "walls": [
            {
                "position": Vector2(0, 0),
                "size": Vector2(800, 20),  # Top wall
                "normal": Vector2(0, 1)
            },
            {
                "position": Vector2(0, 580),
                "size": Vector2(800, 20),  # Bottom wall
                "normal": Vector2(0, -1)
            },
            {
                "position": Vector2(0, 0),
                "size": Vector2(20, 600),  # Left wall
                "normal": Vector2(1, 0)
            },
            {
                "position": Vector2(780, 0),
                "size": Vector2(20, 600),  # Right wall
                "normal": Vector2(-1, 0)
            }
        ]
    },
    
    "top": {
        "name": "top",
        "grid_position": Vector2(1, 0),
        "world_position": Vector2(800, 0),
        "size": Vector2(800, 600),
        "goals": [
            {
                "zone_id": "top_goal",
                "local_position": Vector2(400, -10),
                "size": Vector2(100, 20),
                "team_defending": 1
            }
        ],
        "doors": [
            {
                "from": "top",
                "to": "center",
                "position": Vector2(400, 590),
                "size": Vector2(100, 20)
            }
        ]
    },
    
    "bottom": {
        "name": "bottom",
        "grid_position": Vector2(1, 2),
        "world_position": Vector2(800, 1200),
        "size": Vector2(800, 600),
        "goals": [
            {
                "zone_id": "bottom_left",
                "local_position": Vector2(350, 610),
                "size": Vector2(100, 20),
                "team_defending": 0
            },
            {
                "zone_id": "bottom_right",
                "local_position": Vector2(450, 610),
                "size": Vector2(100, 20),
                "team_defending": 0
            }
        ],
        "doors": [
            {
                "from": "bottom",
                "to": "center",
                "position": Vector2(400, 10),
                "size": Vector2(100, 20)
            }
        ]
    },
    
    "left": {
        "name": "left",
        "grid_position": Vector2(0, 1),
        "world_position": Vector2(0, 600),
        "size": Vector2(800, 600),
        "goals": [
            {
                "zone_id": "left_goal",
                "local_position": Vector2(-10, 300),
                "size": Vector2(20, 100),
                "team_defending": 3
            }
        ],
        "doors": [
            {
                "from": "left",
                "to": "center",
                "position": Vector2(790, 300),
                "size": Vector2(20, 100)
            }
        ]
    },
    
    "right": {
        "name": "right",
        "grid_position": Vector2(2, 1),
        "world_position": Vector2(1600, 600),
        "size": Vector2(800, 600),
        "goals": [
            {
                "zone_id": "right_goal",
                "local_position": Vector2(810, 300),
                "size": Vector2(20, 100),
                "team_defending": 2
            }
        ],
        "doors": [
            {
                "from": "right",
                "to": "center",
                "position": Vector2(10, 300),
                "size": Vector2(20, 100)
            }
        ]
    }
}
```

---

## 3. INITIALIZATION SEQUENCE DIAGRAM

```
Timeline of GameManager._ready():

T=0ms    GameManager creates child nodes
         ├─ Create RoomManager (Node2D)
         ├─ Create PlayerManager (Node)
         ├─ Create Ball (CharacterBody2D)
         └─ Create CameraController (Camera2D)
         
T=5ms    RoomManager._ready()
         ├─ load_rooms()
         │  ├─ Create central room (ColorRect + Walls + Goals + Doors)
         │  ├─ Create top room
         │  ├─ Create bottom room
         │  ├─ Create left room
         │  └─ Create right room
         ├─ Set active_room = "center"
         └─ Ready: true
         
T=15ms   PlayerManager._ready()
         ├─ spawn_players()
         │  ├─ Create Player 1 (Sprite + CollisionShape)
         │  ├─ Create Player 2 (Sprite + CollisionShape)
         │  ├─ Create Player 3 (Sprite + CollisionShape)
         │  └─ Position each player in center room
         └─ Ready: true
         
T=20ms   Ball._ready()
         ├─ Create ball sprite (white circle)
         ├─ Create collision shape
         ├─ Position at center room center
         ├─ velocity = Vector2.ZERO
         ├─ Connect to PlayerManager & RoomManager
         └─ Ready: true
         
T=23ms   CameraController._ready()
         ├─ Set target = Ball
         ├─ Set current_position = ball.position
         ├─ Set zoom appropriate for 800x600 room view
         └─ Ready: true
         
T=25ms   GameManager connects all signals
         ├─ player_manager.player_moved.connect(...)
         ├─ player_manager.player_boosted.connect(...)
         ├─ ball.goal_scored.connect(...)
         ├─ ball.collision_with_player.connect(...)
         ├─ room_manager.room_changed.connect(...)
         └─ room_manager.door_entered.connect(...)
         
T=25ms   GameManager emits: game_started
         
T=30ms   First _process() cycle begins
         └─ All systems operational
```

---

## 4. METHOD CALL FLOW DIAGRAM (_process per frame)

```
Frame 0: Input & Movement
├─ PlayerManager.update_input(delta)
│  ├─ Get Input.get_axis() for arrow keys
│  ├─ Get Input.is_action_pressed("jump") for space
│  ├─ Update each player.input_vector
│  └─ Set each player.is_boosting
│
├─ PlayerManager.update_player_physics(delta)
│  ├─ For each player:
│  │  ├─ velocity = input_vector * MOVE_SPEED
│  │  ├─ velocity *= DECELERATION  (if no input)
│  │  ├─ if boosting:
│  │  │   └─ impulse = (ball.pos - player.pos).normalized() * BOOST_FORCE
│  │  ├─ position += velocity * delta
│  │  ├─ rotation = atan2(ball.y - y, ball.x - x)
│  │  └─ clamp(position, room_min, room_max)
│
├─ Ball.update_physics(delta)
│  ├─ velocity *= FRICTION  (0.98)
│  ├─ Clamp velocity.length() to MAX_SPEED
│  ├─ position += velocity * delta
│  │
│  ├─ check_room_walls()
│  │  ├─ Clamp position to room bounds
│  │  └─ If clamped: reverse & reduce velocity component
│  │
│  ├─ check_player_collision()
│  │  ├─ For each player:
│  │  │  ├─ distance = position.distance_to(player.position)
│  │  │  ├─ if distance < (10 + 15):
│  │  │  │   └─ apply_collision_response(player)
│  │  │  │      ├─ Calculate normal (ball → away from player)
│  │  │  │      ├─ Transfer momentum (50% of player velocity)
│  │  │  │      ├─ Reflect velocity
│  │  │  │      ├─ Clamp to max_speed
│  │  │  │      └─ Separate (avoid sticking)
│  │
│  └─ check_goal_collision()
│     ├─ For each goal in current room:
│     │  ├─ if ball.position inside goal bounds:
│     │  │  └─ Emit: goal_scored(zone_id, defending_team)
│     │  │     └─ Set is_in_goal = true
│
├─ CameraController.update_camera(delta)
│  ├─ desired_position = target.position (ball)
│  ├─ current_position = current_position.lerp(desired_position, 0.1)
│  ├─ global_position = current_position
│  └─ clamp_to_room()
│     └─ Restrict camera to current room bounds (±400x ±300y)
│
└─ GameManager.on_goal_scored()
   ├─ Emit: goal_scored(zone, team)
   └─ ball.reset_position()
      ├─ position = room_center
      └─ velocity = Vector2.ZERO
```

---

## 5. STATE MACHINE (Future - Phase 2)

```
Phase 1: No complex states (single "Playing" state)

Phase 2 will add:
      ┌─────────────────┐
      │   MENU_START    │
      └────────┬────────┘
               │ start_game()
               ▼
      ┌─────────────────┐
      │    PLAYING      │◄──┐
      └────┬────────┬───┘   │
           │        │       │ resume_game()
      pause│        │goal   │
           │        │       │
           ▼        ▼       │
        ┌──────────────┐    │
        │   PAUSED     ├────┘
        └──────────────┘
```

---

## 6. File Structure After Phase 1 Implementation

```
Projectyle/
├── project.godot
├── PHASE1_ARCHITECTURE_PART1.md
├── PHASE1_ARCHITECTURE_PART2.md
├── PHASE1_ARCHITECTURE_SUMMARY.md
├── PHASE1_CLASS_DIAGRAMS.md (this file)
│
├── scripts/
│  ├── game_manager.gd ✓
│  ├── room_manager.gd ✓
│  ├── room_configs.gd ✓
│  ├── player_manager.gd ✓
│  ├── player.gd ✓
│  ├── ball.gd ✓
│  └── camera_controller.gd ✓
│
├── scenes/
│  ├── game.tscn
│  ├── room/
│  │  ├── central_room.tscn
│  │  ├── top_room.tscn
│  │  ├── bottom_room.tscn
│  │  ├── left_room.tscn
│  │  └── right_room.tscn
│  ├── player/
│  │  ├── player.tscn
│  │  └── player_sprite.png
│  └── ball/
│     ├── ball.tscn
│     └── ball_sprite.png
│
├── assets/
│  └── graphics/
│     ├── player_sprite.png (20x20 blue)
│     └── ball_sprite.png (20x20 white)
│
└── _bmad/ (BMAD generated files)
```

This comprehensive architecture is now ready for implementation!
