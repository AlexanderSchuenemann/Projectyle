# PHASE 1 ARCHITECTURE - Complete Documentation

Welcome to the **Phase 1 Architecture Design** for Projectyle! This folder contains everything needed to implement the core 3-Player Air Hockey gameplay.

## 📚 Documentation Files

### 1. **[PHASE1_ARCHITECTURE_SUMMARY.md](PHASE1_ARCHITECTURE_SUMMARY.md)** ⭐ START HERE
- Quick reference guide
- System overview at a glance
- Critical physics parameters
- Implementation dependencies
- Edge cases checklist
- **Perfect for:** Getting oriented, understanding big picture

### 2. **[PHASE1_ARCHITECTURE_PART1.md](PHASE1_ARCHITECTURE_PART1.md)** 
- System overview diagrams (ASCII art)
- Signal/event flow
- Core class structures (5 systems):
  - GameManager
  - RoomManager
  - PlayerManager
  - Ball System
  - CameraController
- Room data structure definitions
- **Perfect for:** Class implementation, method signatures

### 3. **[PHASE1_ARCHITECTURE_PART2.md](PHASE1_ARCHITECTURE_PART2.md)**
- Physics formulas with detailed math
- Ball movement (friction, velocity, speed clamping)
- Player movement (input, deceleration, rotation, boost)
- Collision response calculations
- Wall bounce physics
- Camera smooth follow algorithm
- Implementation checklist (Day-by-day plan)
- Signal/event flow specifications
- Edge cases and solutions
- Testing plan and performance benchmarks
- **Perfect for:** Physics coding, debugging, testing

### 4. **[PHASE1_CLASS_DIAGRAMS.md](PHASE1_CLASS_DIAGRAMS.md)**
- Complete class hierarchy diagrams
- Detailed data structures
- Room configuration format (JSON)
- Initialization sequence timeline
- Method call flow per frame
- State machine diagram (Phase 2)
- Final file structure overview
- **Perfect for:** Understanding architecture deeply, code review

---

## 🎮 Quick Start for Developers

### Reading Order:
1. Start with **SUMMARY** (5 min) → Understand overall structure
2. Read **PART 1** (15 min) → Learn class responsibilities
3. Study **PART 2** (30 min) → Understand physics & implementation
4. Reference **CLASS DIAGRAMS** (20 min) → Deep understanding
5. Begin coding using provided class signatures

### Key Facts to Remember:
```
✓ 5 Core Systems: RoomManager, PlayerManager, Ball, Camera, GameManager
✓ Singleton managers, Signal-based communication
✓ Physics: 60 FPS, 0.98 friction, 0.85 elasticity, 600 px/sec max speed
✓ Players: 400 px/sec movement, instant rotation, boost = 2.5x velocity
✓ Camera: Smooth follow with 0.1 lerp factor, clamped to room
✓ 5 Rooms: Center (4 goals) + 4 side rooms (1 goal each)
```

---

## 🛠️ Implementation Roadmap

### Phase 1 Timeline: 5-7 Days

| Day | System | Hours | Status |
|-----|--------|-------|--------|
| 1 | RoomManager | 8-12 | ⏳ To Do |
| 2 | PlayerManager | 6-8 | ⏳ To Do |
| 2 | Ball System | 8-10 | ⏳ To Do (parallel) |
| 3 | CameraController | 4-6 | ⏳ To Do |
| 4-5 | Integration & Testing | 8-12 | ⏳ To Do |

**Total: 34-50 hours**

---

## 🎯 Success Criteria

After Phase 1, the game should:

- ✅ Load 5 rooms in cross layout
- ✅ Spawn 3 players (top, right, left positions)
- ✅ Players move with arrow keys + Space boost
- ✅ Ball physics with friction & collision
- ✅ Player-ball momentum transfer
- ✅ Ball bounces off walls
- ✅ Goals detected and scored
- ✅ Camera smoothly follows ball
- ✅ Room transitions work
- ✅ 60 FPS performance
- ✅ No physics bugs or clipping

---

## 📊 Architecture Overview

```
                    GameManager (Orchestrator)
                           │
        ┌──────────────────┼──────────────────┐
        ▼                  ▼                  ▼
   RoomManager       PlayerManager           Ball
   (5 Rooms)        (3 Players)          (Physics)
        │                  │                  │
        └──────────────────┼──────────────────┘
                           │
                    CameraController
                    (Smooth Follow)
```

**Key Design Principles:**
- Component-based architecture
- Event-driven via Godot Signals
- Singleton pattern for managers
- Clear separation of concerns
- Fully testable in isolation

---

## 🧮 Critical Physics Parameters

```gdscript
# Ball
FRICTION = 0.98              # Exponential decay per frame
ELASTICITY = 0.85            # Energy loss on wall bounce
MAX_SPEED = 600              # Pixels/sec absolute maximum

# Player
MOVE_SPEED = 400             # Base movement speed
BOOST_FORCE = 1000           # Impulse toward ball (2.5x velocity)
DECELERATION = 0.95          # Friction for player

# Camera
LERP_FACTOR = 0.1            # 10% interpolation per frame
ROOM_MARGIN = (400, 300)     # Half viewport clamp

# Collision
MOMENTUM_TRANSFER = 0.5      # 50% of player momentum to ball
SEPARATION_MARGIN = 5        # Pixels to avoid sticking
```

---

## 📋 Class Signatures (Abbreviated)

### GameManager
```gdscript
class_name GameManager extends Node
var room_manager: RoomManager
var player_manager: PlayerManager
var ball_system: Ball
var camera_controller: CameraController

func _ready() -> void
func _process(delta: float) -> void
func on_goal_scored(goal_zone: String, scoring_team: int) -> void

signal game_started
signal goal_scored(goal_zone: String, team: int)
```

### RoomManager
```gdscript
class_name RoomManager extends Node2D
var rooms: Dictionary
var current_room: String
var active_room: Room

func load_rooms() -> void
func switch_room(room_name: String) -> void
func get_active_room() -> Room
func get_wall_collisions() -> Array[Wall]
func get_goal_zones() -> Array[Goal]

signal room_changed(room_name: String)
```

### PlayerManager
```gdscript
class_name PlayerManager extends Node
var players: Array[Player]
var player_count: int = 3

func spawn_players(central_room: Room) -> void
func update_input(delta: float) -> void
func update_player_physics(player: Player, delta: float) -> void
func get_player(player_id: int) -> Player

signal player_moved(player_id: int, position: Vector2)
signal player_boosted(player_id: int)
```

### Ball
```gdscript
class_name Ball extends CharacterBody2D
var position: Vector2
var velocity: Vector2
var radius: float = 10.0
var max_speed: float = 600.0
var current_room: String = "center"

func update_physics(delta: float) -> void
func check_room_walls() -> void
func check_goal_collision() -> void
func check_player_collision(player: Player) -> void
func apply_collision_response(player: Player) -> void
func reset_position() -> void

signal goal_scored(goal_zone: String, team_id: int)
signal room_changed(room_name: String)
```

### CameraController
```gdscript
class_name CameraController extends Camera2D
var target: Node2D
var lerp_factor: float = 0.1
var current_position: Vector2

func update_camera(delta: float) -> void
func clamp_to_room() -> void
func follow_ball(ball: Ball) -> void

signal camera_moved(position: Vector2)
```

---

## 🔗 Related Documentation

- **GAMEPLAY_SPECIFICATION.md** - Game mechanics and rules
- **SYSTEM_ARCHITECTURE.md** - Full 13-system architecture
- **DEVELOPMENT_ROADMAP.md** - 5-phase development plan (5 weeks)
- **BMAD_PHASE1_QUICK_START.md** - Implementation prompts for BMAD agents

---

## 🚀 Ready to Code?

1. ✅ You've read PHASE1_ARCHITECTURE_SUMMARY.md
2. ✅ You understand the 5 core systems
3. ✅ You know the physics parameters
4. ✅ You're ready to implement RoomManager

### Next Step:
Launch BMAD with STEP 1 prompt from **BMAD_PHASE1_QUICK_START.md**:

```
Implement RoomManager system according to PHASE1_ARCHITECTURE_PART1.md 
Section 2.2 and PART2.md Section 5 STEP 1. Create room_manager.gd, 
room_configs.gd, verify all 5 rooms load correctly with proper geometry.
```

---

## 📞 Questions or Issues?

If you need clarification on:
- **Physics calculations** → See PHASE1_ARCHITECTURE_PART2.md Section 4
- **Class structure** → See PHASE1_CLASS_DIAGRAMS.md
- **Implementation details** → See PHASE1_ARCHITECTURE_PART1.md
- **Edge cases** → See PHASE1_ARCHITECTURE_PART2.md Section 7
- **Testing plan** → See PHASE1_ARCHITECTURE_PART2.md Section 8

---

**Last Updated:** Phase 1 Architecture Complete ✓
**Status:** Ready for Implementation
**Next Phase:** Phase 2 (Scoring System, UI, Sound)
