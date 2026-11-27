# PHASE 1 ARCHITECTURE SUMMARY & QUICK REFERENCE

## Quick Start Overview

The Phase 1 architecture defines 5 core systems for Projectyle:

```
INPUT → PLAYERS → BALL ← CAMERA
                   ↓
              ROOM MANAGER
```

## Core Systems at a Glance

| System | Responsibility | Key Files | Est. Hours |
|--------|-----------------|-----------|-----------|
| **RoomManager** | Load 5 rooms, manage layout, doors | room_manager.gd, room_configs.gd | 8-12 |
| **PlayerManager** | Control 3 players, input, movement | player_manager.gd, player.gd | 6-8 |
| **Ball** | Physics, collisions, scoring | ball.gd | 8-10 |
| **CameraController** | Soft-follow tracking | camera_controller.gd | 4-6 |
| **GameManager** | Orchestration, initialization | game_manager.gd | 4-6 |

**Total: 34-50 hours (~5-7 days)**

---

## Critical Physics Parameters

```gdscript
# Ball
FRICTION = 0.98              # per frame (stops in 3 sec)
ELASTICITY = 0.85            # wall bounce energy retention
MAX_SPEED = 600              # px/sec max velocity

# Player
MOVE_SPEED = 400             # px/sec movement
BOOST_FORCE = 1000           # px/sec impulse toward ball
DECELERATION = 0.95          # per frame (stops in 1.3 sec)

# Camera
LERP_FACTOR = 0.1            # 10% interpolation per frame
ROOM_MARGIN = Vector2(400, 300)  # half viewport size

# Collision
PLAYER_RADIUS = 15           # pixels
BALL_RADIUS = 10             # pixels
COLLISION_THRESHOLD = 25     # sum of radii
MOMENTUM_TRANSFER = 0.5      # 50% of player velocity
```

---

## Implementation Dependencies

```
DAY 1: RoomManager
  └─ Define Room data structure
  └─ Create 5 room configurations
  └─ Load rooms, walls, goals, doors

DAY 2: PlayerManager + Ball (parallel)
  ├─ PlayerManager: Input, movement, rotation
  ├─ Ball: Physics, friction, collision detection
  └─ Test player-ball interactions

DAY 3: CameraController + Integration
  ├─ Camera: Smooth follow, room clamping
  ├─ GameManager: Wire all systems
  └─ Full integration testing

DAY 4-5: Testing & Polish
  ├─ Physics tuning
  ├─ Performance optimization
  ├─ Bug fixes
  └─ Gameplay balance
```

---

## Key Design Decisions

### 1. **Singleton Pattern for Managers**
- **Why:** Global access, single instance per manager
- **Trade-off:** Less testable in isolation, but simpler architecture
- **Code:** `var room_manager = get_node("/root/GameManager/RoomManager")`

### 2. **Signal-Based Communication**
- **Why:** Loose coupling between systems
- **Trade-off:** Harder to trace data flow
- **Code:** `ball.goal_scored.connect(_on_goal_scored)`

### 3. **Discrete Collision Detection**
- **Why:** Fast, simple, sufficient for 60 FPS
- **Trade-off:** May miss collisions at extreme velocities
- **Mitigation:** Max speed = 600 px/s, ball moves max 10px/frame

### 4. **Exponential Friction Model**
- **Why:** Realistic air hockey feel, math is simple
- **Trade-off:** Never fully stops (asymptotic)
- **Mitigation:** Negligible speed after 100 frames

### 5. **Instant Player Rotation**
- **Why:** 60 FPS updates feel smooth, reduces latency
- **Trade-off:** May look twitchy with jerky ball movement
- **Mitigation:** Smooth camera follows player perspective

---

## Room Layout Details

```
                   TOP ROOM (800x600)
                        ↓
     ┌─────────────────────────────────────┐
     │                                     │
LEFT │        CENTER ROOM (800x600)       │ RIGHT
ROOM │                                     │  ROOM
 ↓   │  P2        [Goal]       P1          │   ↓
     │  ◆          🎯          ◆           │
     │   ◆          🎯         ◆           │
     │                                     │
     │        P3            [Ball]         │
     │        ◆◆◆◆◆◆◆◆◆◆◆◆◆◆○             │
     │        ◆◆◆◆◆◆◆◆◆◆◆◆◆◆             │
     │                                     │
     │        [Goal]          [Goal]       │
     │        🎯              🎯           │
     │        🎯              🎯           │
     └─────────────────────────────────────┘
                        ↓
                  BOTTOM ROOM (800x600)
                   [Goal] [Goal]
                    🎯    🎯
```

**Room Connections:**
- Central (1,1): 4 doors (top, bottom, left, right)
- Top (1,0): 1 door to center (south)
- Bottom (1,2): 1 door to center (north)
- Left (0,1): 1 door to center (east)
- Right (2,1): 1 door to center (west)

---

## Critical Implementation Notes

### RoomManager
```gdscript
# Room positions (world coordinates)
center_room.position = Vector2(800, 600)
top_room.position = Vector2(800, 0)
bottom_room.position = Vector2(800, 1200)
left_room.position = Vector2(0, 600)
right_room.position = Vector2(1600, 600)

# Each room: 800x600 pixels
# Players spawn 150px from center toward their goal
# Ball spawns at room center
```

### PlayerManager
```gdscript
# Player spawn positions (relative to room center)
Player 1 (top):    center + Vector2(0, -150)
Player 2 (right):  center + Vector2(150, 0)
Player 3 (left):   center + Vector2(-150, 0)

# Always auto-rotate toward ball
# Movement speed: 400 px/sec constant
# Boost adds 50% momentum transfer to ball
```

### Ball Physics
```gdscript
# Every frame:
# 1. velocity *= 0.98  (friction)
# 2. position += velocity * delta
# 3. Check collisions (walls, players, goals)
# 4. Clamp velocity to 600 px/sec

# Wall collision: reflect velocity, apply 0.85 elasticity
# Player collision: transfer 50% of player momentum
# Goal collision: emit signal, wait for reset
```

### CameraController
```gdscript
# Smooth follow using lerp
desired_position = ball.position
current_position = current_position.lerp(desired_position, 0.1)
camera.global_position = current_position

# Clamp to current room
# Prevents showing adjacent rooms unless ball crossing
```

---

## Signal Flow Checklist

```
[ ] GameManager._ready() initializes all 5 systems
[ ] RoomManager loads 5 rooms with correct geometry
[ ] PlayerManager spawns 3 players at correct positions
[ ] Ball spawns at center with zero velocity
[ ] CameraController focuses on ball
[ ] All signals connected before _process() starts
[ ] Player input → PlayerManager → update velocity
[ ] Ball update → collision checks → goal detection
[ ] Camera update → lerp follow → room clamping
[ ] Goal detection → emit signal → reset ball
```

---

## Edge Cases to Test First

1. **Ball sticking to player** → Check separation logic
2. **Ball escaping through walls** → Verify clamping works
3. **Multiple collisions per frame** → Process order matters
4. **Camera jerking at room transitions** → Clamp logic
5. **Goal not detecting** → Area2D collision layers
6. **Player spinning** → Rotation should be smooth at 60 FPS

---

## Performance Targets

| Metric | Target | Actual | Status |
|--------|--------|--------|--------|
| Frame Rate | 60 FPS | TBD | ⏳ |
| Input Latency | <33ms | TBD | ⏳ |
| Physics Update | <5ms | TBD | ⏳ |
| Memory | <100MB | TBD | ⏳ |

---

## Documentation Files for Phase 1

| File | Purpose | Status |
|------|---------|--------|
| **PHASE1_ARCHITECTURE_PART1.md** | System diagrams, class structures | ✓ Created |
| **PHASE1_ARCHITECTURE_PART2.md** | Physics formulas, edge cases, testing | ✓ Created |
| **PHASE1_ARCHITECTURE_SUMMARY.md** | This file - quick reference | ✓ Created |
| **game_manager.gd** | Main orchestrator | ⏳ To implement |
| **room_manager.gd** | Room loading and management | ⏳ To implement |
| **player_manager.gd** | Player control system | ⏳ To implement |
| **player.gd** | Individual player logic | ⏳ To implement |
| **ball.gd** | Ball physics and collisions | ⏳ To implement |
| **camera_controller.gd** | Smooth camera following | ⏳ To implement |
| **room_configs.gd** | Room data definitions | ⏳ To implement |

---

## Ready to Start Implementation?

✓ Architecture designed
✓ Physics formulas defined  
✓ Dependencies mapped
✓ Edge cases documented
✓ Testing plan created

**Next Step:** Use `/bmad-dev` with BMAD_PHASE1_QUICK_START.md STEP 1

```
Prompt: "Implement RoomManager system according to PHASE1_ARCHITECTURE_PART1.md 
Section 2.2 and PART2.md Section 5 STEP 1. Create room_manager.gd, 
room_configs.gd, verify all 5 rooms load correctly with proper geometry."
```

---

## Success Looks Like...

After Phase 1 completion:
- 3 players visible on screen in central room
- Arrow keys move players smoothly
- Space boosts ball toward that player
- Ball bounces with realistic physics
- Camera smoothly follows ball
- Can shoot ball into adjacent rooms
- Goals are detected when ball enters
- Game restarts after score
- Consistent 60 FPS performance
- Code is documented and ready for Phase 2 (UI, scoring, teams)

