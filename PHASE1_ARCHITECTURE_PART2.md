# PHASE 1 ARCHITECTURE DESIGN - PART 2
# Physics Formulas, Implementation Order & Edge Cases

## 4. PHYSICS FORMULAS & CALCULATIONS

### 4.1 Ball Movement Physics

**Friction Model (Exponential Decay):**
```
velocity_new = velocity_old * FRICTION_FACTOR
where FRICTION_FACTOR = 0.98 per frame

This means:
- After 1 frame: v = v₀ × 0.98
- After 10 frames: v = v₀ × 0.98¹⁰ ≈ v₀ × 0.817
- After 50 frames: v = v₀ × 0.98⁵⁰ ≈ v₀ × 0.364
- After 100 frames: v = v₀ × 0.98¹⁰⁰ ≈ v₀ × 0.133

At 60 FPS, ball comes to ~90% rest in ~2.8 seconds
```

**Position Update:**
```
position_new = position_old + velocity × delta_time

Example at 60 FPS (delta = 1/60 = 0.0167s):
If velocity = 300 px/s:
  Δposition = 300 × 0.0167 = 5 pixels per frame
```

**Speed Clamping:**
```
if velocity.length() > MAX_SPEED:
    velocity = velocity.normalized() * MAX_SPEED

Maintains max velocity of 600 px/sec regardless of input
```

### 4.2 Player Movement Physics

**Input-Based Velocity:**
```
input_vector = Vector2(
    Input.get_axis("ui_left", "ui_right"),
    Input.get_axis("ui_up", "ui_down")
).normalized()

velocity = input_vector * MOVE_SPEED
         = input_vector * 400  # px/sec

This creates 8-directional movement (4 cardinal + 4 diagonal)
```

**Deceleration:**
```
velocity *= DECELERATION_FACTOR  # 0.95 per frame

When no input:
- After 1 frame: v = v₀ × 0.95
- After 10 frames: v = v₀ × 0.95¹⁰ ≈ v₀ × 0.599
- After 20 frames: v = v₀ × 0.95²⁰ ≈ v₀ × 0.358

Player stops in ~1.3 seconds (at 60 FPS)
```

**Auto-Rotation (Face Ball):**
```
angle_to_ball = atan2(ball.y - player.y, ball.x - player.x)
player.rotation = angle_to_ball

Instant rotation (60 FPS updates) = smooth-looking followship
```

**Boost System:**
```
When Space pressed:
  boost_direction = (ball.position - player.position).normalized()
  boost_velocity = boost_direction * BOOST_FORCE
  velocity += boost_velocity * delta
  
where BOOST_FORCE = 1000 px/sec
Maximum boost velocity added per frame: 1000 × (1/60) ≈ 16.7 px
```

### 4.3 Player-Ball Collision Response

**Collision Detection:**
```
distance = ball.position.distance_to(player.position)
collision_radius = ball.radius + player.radius  # 10 + 15 = 25

if distance < collision_radius:
    collision_detected = true
```

**Momentum Transfer (Elastic-ish):**
```
1. Calculate collision normal
   collision_normal = (ball.position - player.position).normalized()

2. Player impact velocity
   if player.is_boosting:
       player_momentum = player.velocity × (BOOST_FORCE / MOVE_SPEED)
       player_momentum = player.velocity × (1000 / 400) = × 2.5
   else:
       player_momentum = player.velocity

3. Transfer momentum to ball (50% transfer efficiency)
   ball.velocity += player_momentum × 0.5

4. Reflect ball away from collision
   ball.velocity = ball.velocity.reflect(collision_normal)

5. Apply elasticity reduction
   if wall_collision:
       ball.velocity *= ELASTICITY  # 0.85

6. Clamp to max speed
   if ball.velocity.length() > MAX_SPEED:
       ball.velocity = ball.velocity.normalized() * MAX_SPEED

7. Separate to prevent sticking
   separation = collision_normal × (collision_radius + 5)
   ball.position = player.position + separation
```

**Example Calculation:**
```
Player 1 (boosting) moving toward ball at:
  player.velocity = 400 px/s = (0, 400) in pixel movement
  player.boost_active = true
  
Ball current velocity: (100, -50) px/s

Collision occurs:

collision_normal = (0, 1)  # Ball is below player
player_momentum = (0, 400) × 2.5 = (0, 1000)
ball.velocity += (0, 1000) × 0.5 = (0, 500)
ball.velocity = (100, -50) + (0, 500) = (100, 450)
ball.velocity = (100, 450).reflect((0, 1)) 
              = (100, -450)  # Y component reversed

Result: Ball shoots downward with 450 px/s Y velocity
```

### 4.4 Wall Collision Physics

**Wall Boundary Check:**
```
room_min = room.position
room_max = room.position + room.size

position.x = clamp(position.x, room_min.x + radius, room_max.x - radius)
position.y = clamp(position.y, room_min.y + radius, room_max.y - radius)

If position was clamped, collision occurred:
  if position.x was clamped:
      velocity.x = -velocity.x × ELASTICITY  # Reverse X, reduce by 15%
  
  if position.y was clamped:
      velocity.y = -velocity.y × ELASTICITY  # Reverse Y, reduce by 15%
```

**Example:**
```
Ball moving right at velocity = (500, 0) px/s
Hits right wall (room_max.x = 800, radius = 10)

Ball position x = 795 (would be 810 outside room)
Clamp: position.x = 800 - 10 = 790

Collision detected:
  velocity.x = -500 × 0.85 = -425
  New velocity = (-425, 0)  # Bounces left at 425 px/s
```

### 4.5 Camera Smooth Follow

**Lerp Algorithm:**
```
desired_position = target.position + offset

camera_position = camera_position.lerp(desired_position, lerp_factor)

where lerp_factor = 0.1 (10% interpolation per frame)

This creates smooth camera following without tweening
```

**Lerp Math:**
```
result = start + (end - start) × t
       = start × (1 - t) + end × t

With t = 0.1:
result = start × 0.9 + end × 0.1

This blends 90% of previous position with 10% of target
Over multiple frames creates smooth exponential approach
```

**Convergence Analysis:**
```
After n frames:
distance_remaining = initial_distance × (1 - 0.1)ⁿ
                   = initial_distance × 0.9ⁿ

n=10:  0.9¹⁰ ≈ 0.349  (35% distance remaining)
n=20:  0.9²⁰ ≈ 0.122  (12% distance remaining)
n=30:  0.9³⁰ ≈ 0.042  (4% distance remaining)

Camera reaches ~96% convergence in 30 frames (~0.5 sec at 60 FPS)
```

**Clamping to Room Bounds:**
```
room_center = room.position + room.size / 2
margin = Vector2(400, 300)  # Half viewport (800x600 / 2)

camera.x = clamp(camera.x, 
    room_center.x - 400, 
    room_center.x + 400)
camera.y = clamp(camera.y, 
    room_center.y - 300, 
    room_center.y + 300)

Prevents camera from showing adjacent rooms
Keeps view centered on current room ±400px horizontally
```

---

## 5. IMPLEMENTATION ORDER & DEPENDENCIES

### Dependency Graph:
```
Phase 1A (Foundation - Days 1-2):
  RoomManager ◄─ (required by all others)
  
Phase 1B (Core Gameplay - Days 3-4):
  PlayerManager ◄─ RoomManager
  Ball ◄─ RoomManager
  
Phase 1C (Integration - Day 5):
  CameraController ◄─ Ball
  GameManager ◄─ All above
  
        ┌──────────────┐
        │  RoomManager │  (Load 5 rooms, walls, goals, doors)
        └────┬─────────┘
             │
        ┌────┴──────────────────┐
        ▼                       ▼
   ┌─────────┐           ┌──────────┐
   │ Player  │           │  Ball    │
   │Manager  │           │  System  │
   └────┬────┘           └────┬─────┘
        │                     │
        └──────────┬──────────┘
                   ▼
            ┌──────────────┐
            │   Camera     │
            │  Controller  │
            └──────┬───────┘
                   ▼
            ┌──────────────┐
            │ GameManager  │
            │(Orchestrator)│
            └──────────────┘
```

### Implementation Checklist:

**STEP 1 - RoomManager (8-12 hours)**
- [ ] Create RoomManager class
- [ ] Define Room data structure
- [ ] Create room_configs.gd with 5 room definitions
- [ ] Implement load_rooms() method
  - [ ] Load central room with 4 goals
  - [ ] Load top, bottom, left, right rooms
  - [ ] Create ColorRect/Sprite for each room floor
  - [ ] Create StaticBody2D walls for each room
  - [ ] Create Area2D for each goal zone
  - [ ] Create Area2D for each door zone
- [ ] Implement switch_room() method
  - [ ] Handle camera transition logic
  - [ ] Update active_room reference
  - [ ] Update player room reference
  - [ ] Update ball room reference
- [ ] Testing: Load rooms, verify positions, test door zones

**STEP 2 - PlayerManager (6-8 hours)**
- [ ] Create PlayerManager class
- [ ] Create Player scene (sprite + collision)
- [ ] Implement spawn_players() 
  - [ ] Place Player 1 at top (0, -150)
  - [ ] Place Player 2 at right (+150, 0)
  - [ ] Place Player 3 at left (-150, 0)
  - [ ] All relative to room center
- [ ] Implement update_input()
  - [ ] Read arrow keys → input_vector
  - [ ] Read space key → is_boosting flag
- [ ] Implement update_player_physics()
  - [ ] Apply velocity = input_vector * MOVE_SPEED
  - [ ] Apply deceleration when no input
  - [ ] Auto-rotate toward ball
  - [ ] Clamp to room bounds
  - [ ] Update position
- [ ] Testing: Move players with arrow keys, rotation, boost

**STEP 3 - Ball System (8-10 hours)**
- [ ] Create Ball class (extends CharacterBody2D)
- [ ] Create ball sprite (white circle, 20px diameter)
- [ ] Implement update_physics()
  - [ ] Apply friction: velocity *= 0.98
  - [ ] Clamp to max_speed (600 px/s)
  - [ ] Update position += velocity * delta
  - [ ] check_room_walls()
  - [ ] check_goal_collision()
  - [ ] check_player_collision()
- [ ] Implement check_room_walls()
  - [ ] Clamp position to room bounds
  - [ ] Reflect velocity on collision
  - [ ] Apply elasticity (0.85)
- [ ] Implement check_goal_collision()
  - [ ] Check each goal zone Area2D
  - [ ] Emit goal_scored signal when detected
- [ ] Implement check_player_collision()
  - [ ] Distance check to each player
  - [ ] apply_collision_response() on collision
- [ ] Testing: Ball physics, bouncing, player collisions, goal detection

**STEP 4 - CameraController (4-6 hours)**
- [ ] Create CameraController class (extends Camera2D)
- [ ] Implement update_camera()
  - [ ] desired_position = target.position
  - [ ] current_position = lerp(current_position, desired_position, 0.1)
  - [ ] Update camera global_position
  - [ ] clamp_to_room()
- [ ] Implement clamp_to_room()
  - [ ] Keep camera centered on current room
  - [ ] Prevent adjacent room visibility
- [ ] Testing: Camera follows ball smoothly, clamping works

**STEP 5 - GameManager Integration (4-6 hours)**
- [ ] Create GameManager as root Node
- [ ] In _ready():
  - [ ] Instantiate RoomManager
  - [ ] Instantiate PlayerManager
  - [ ] Instantiate Ball
  - [ ] Instantiate CameraController
  - [ ] Connect all signals
  - [ ] Load central room
  - [ ] Spawn 3 players
  - [ ] Position camera on ball
- [ ] In _process(delta):
  - [ ] Call player_manager.update_input()
  - [ ] Call player_manager.update_player_physics(delta)
  - [ ] Call ball.update_physics(delta)
  - [ ] Call camera_controller.update_camera(delta)
  - [ ] Handle goal_scored signals
- [ ] Implement goal_scored() handler
  - [ ] Emit signal to UI/scoring system
  - [ ] Reset ball position
  - [ ] (Phase 2: Update score display)
- [ ] Testing: Full game flow, all 5 systems working together

**STEP 6 - Testing & Polish (4-8 hours)**
- [ ] Gameplay testing (all 3 players)
- [ ] Physics tuning (friction, elasticity, speed)
- [ ] Camera smoothness verification
- [ ] Goal detection accuracy
- [ ] Room transition edge cases
- [ ] Collision edge cases
- [ ] Performance profiling (target 60 FPS)
- [ ] Bug fixes from testing

**Total Phase 1 Estimate: 34-50 hours (~5-7 days)**

---

## 6. SIGNAL/EVENT FLOW SPECIFICATIONS

```gdscript
# GameManager -> GameStateManager
signal game_started
signal game_paused
signal game_resumed
signal game_ended
signal goal_scored(goal_zone: String, scoring_team: int)

# RoomManager -> GameManager
signal room_changed(room_name: String)
signal door_entered(from_room: String, to_room: String)
signal door_exited(room_name: String)

# PlayerManager -> GameManager
signal player_moved(player_id: int, position: Vector2)
signal player_boosted(player_id: int)

# Ball -> GameManager, ScoringSystem
signal goal_scored(goal_zone: String, team_id: int)
signal room_changed(room_name: String)
signal collision_with_player(player_id: int)
signal collision_with_wall()

# CameraController -> (internal only, no outgoing signals)

# Signal Connection Order (in GameManager._ready()):
1. player_manager.player_moved.connect(_on_player_moved)
2. player_manager.player_boosted.connect(_on_player_boosted)
3. ball.goal_scored.connect(_on_goal_scored)
4. ball.collision_with_player.connect(_on_ball_hit_player)
5. room_manager.room_changed.connect(_on_room_changed)
6. room_manager.door_entered.connect(_on_door_entered)
```

---

## 7. EDGE CASES & POTENTIAL ISSUES

### 7.1 Physics Edge Cases

**Issue: Ball Sticking to Player**
- Symptom: Ball doesn't move away from player after collision
- Root Cause: Separation distance calculation too small
- Solution: Use `position = player.position + normal * (collision_radius + 5)`
  where 5 is a safety margin

**Issue: Ball Speed Exceeds Max During Boost**
- Symptom: Ball velocity grows unbounded with repeated boosts
- Root Cause: No speed clamping after collision response
- Solution: Always clamp after apply_collision_response()

**Issue: Ball Passes Through Walls at High Speed**
- Symptom: Ball escapes room at frame boundaries
- Root Cause: Discrete collision detection at high velocity
- Solution: Implement swept collision or reduce physics timestep
  Alternative: Reduce max_speed to 600 px/s (empirically safe)

**Issue: Multiple Simultaneous Collisions**
- Symptom: Ball collides with 2-3 objects in one frame
- Root Cause: 60 FPS discrete timesteps, ball moves 10px/frame at max speed
- Solution: Process collisions in priority order:
  1. Player collisions first
  2. Wall collisions second
  3. Goal collisions last

### 7.2 Input & Control Edge Cases

**Issue: Diagonal Movement Not Smooth**
- Symptom: Movement feels jerky when holding diagonals
- Root Cause: Instant input sampling, no acceleration ramping
- Solution: Movement is acceptable as-is for arcade game feel
  Alternative: Add velocity acceleration over 100ms ramp

**Issue: Boost Spam Gives Unfair Advantage**
- Symptom: Holding space gives continuous impulse
- Root Cause: Boost applied every frame while space held
- Solution: Implement boost cooldown (Phase 2)
  For now: Document as intended behavior (arcade game)

**Issue: Player Rotation Causes Disorientation**
- Symptom: 360° rotation feels unnatural
- Root Cause: Instant look_at() behavior
- Solution: Rotation is correct - smooth camera follows player view

### 7.3 Room Transition Edge Cases

**Issue: Ball Gets Stuck at Door Boundary**
- Symptom: Ball oscillates at door entrance/exit
- Root Cause: Collision detection thinks ball is in both rooms
- Solution: Use door Area2D exclusive zones (each room "owns" its doors)

**Issue: Player Teleports to Wrong Room**
- Symptom: Player appears in adjacent room incorrectly
- Root Cause: Player position not updated with ball.switched_room signal
- Solution: Connect player position to room_manager.room_changed signal

**Issue: Camera Clips to Wrong Room on Transition**
- Symptom: Camera shows partial views of multiple rooms
- Root Cause: Camera clamping not updated for new room
- Solution: Update room_manager reference before camera.clamp_to_room()

### 7.4 Scoring & Goal Detection Edge Cases

**Issue: Same Goal Counted Multiple Times**
- Symptom: Single shot scores 2-3 points
- Root Cause: Goal Area2D detects ball multiple frames
- Solution: Use one-shot detection: set `is_in_goal = true` on first hit
  Only score when transitioning false→true

**Issue: Goal Not Detected in Corner Regions**
- Symptom: Ball at goal edge doesn't trigger scoring
- Root Cause: Area2D shape too small
- Solution: Make goal zones slightly wider than door openings
  Extend goal zones 50px into room (not just 20px thickness)

**Issue: Wrong Team Gets Goal Credit**
- Symptom: Team 2 scores in Team 1 goal
- Root Cause: Goal zone definition doesn't match defending team
- Solution: Verify goal_data.defending_team matches room definition
  Central room: Team 1=top, Team 2=right, Team 3=left, Team 0=bottom

### 7.5 Performance Edge Cases

**Issue: Frame Rate Drops Below 60 FPS**
- Symptom: Game stutters, ball movement jerky
- Root Cause: Too many collision checks per frame
- Solution: 
  - Spatial hashing for collision broad-phase (Phase 2)
  - Reduce physics update frequency (not recommended)
  - Current approach sufficient for 3 players + 5 rooms

**Issue: Memory Leak with Room Switching**
- Symptom: Memory usage grows over time
- Root Cause: Old room objects not freed on room_changed
- Solution: Use queue_free() on deactivated room nodes
  Verify: Monitor memory in profiler while switching rooms

**Issue: Input Lag on Slower Devices**
- Symptom: Player controls feel unresponsive
- Root Cause: Input processing in _process() instead of _input()
- Solution: Keep update_input() in _process() for consistency
  Alternative: Use _input() callback for immediate response

---

## 8. TESTING PLAN FOR PHASE 1

### 8.1 Unit Tests (GDScript)

```gdscript
# tests/test_ball_physics.gd
func test_friction_application() -> void:
    var ball = Ball.new()
    ball.velocity = Vector2(100, 100)
    var original_speed = ball.velocity.length()
    ball.update_physics(1.0 / 60.0)
    var new_speed = ball.velocity.length()
    assert(new_speed < original_speed)
    assert(abs(new_speed - original_speed * 0.98) < 0.1)

# tests/test_collision_response.gd
func test_player_ball_collision() -> void:
    var ball = Ball.new()
    var player = Player.new()
    ball.position = Vector2(100, 100)
    player.position = Vector2(105, 105)
    ball.velocity = Vector2(0, 0)
    player.velocity = Vector2(100, 0)
    
    ball.check_player_collision(player)
    
    # Ball should gain velocity
    assert(ball.velocity.length() > 0)
    # Ball should move away
    assert(ball.position.distance_to(player.position) > 25)

# tests/test_camera_lerp.gd
func test_camera_smooth_follow() -> void:
    var camera = CameraController.new()
    camera.current_position = Vector2(0, 0)
    var ball = Node2D.new()
    ball.position = Vector2(100, 0)
    camera.target = ball
    
    # 10 frames of lerp
    for i in range(10):
        camera.update_camera(1.0 / 60.0)
    
    # Should be close to target but not exactly there
    var distance = camera.current_position.distance_to(Vector2(100, 0))
    assert(distance < 50)  # Within 50% of target
    assert(distance > 0)   # Not exactly at target
```

### 8.2 Integration Tests

**Test Scenario 1: Basic Gameplay**
- Load game
- 3 players spawn at correct positions
- Ball at center
- Camera follows ball
- Players move with arrow keys
- Rotation toward ball works
- Space boost accelerates toward ball
✓ Expected: Smooth movement, correct physics

**Test Scenario 2: Ball Physics**
- Hit ball with boost
- Ball moves away from player
- Ball slows down over time (friction)
- Ball bounces off walls
- Bounces lose energy (elasticity = 0.85)
✓ Expected: Realistic arc hockey physics

**Test Scenario 3: Goal Scoring (Central Room)**
- Hit ball toward Player 1 goal (top)
- Ball enters goal zone
- Scoring system detects goal
- Ball resets to center
- Game continues
✓ Expected: Goal scored, game continues

**Test Scenario 4: Room Transition**
- Hit ball through top door
- Ball moves to top room
- Camera follows smoothly
- Players can enter top room (Phase 2)
- Ball bounces in top room correctly
✓ Expected: Ball follows room rules, camera correct

**Test Scenario 5: Multi-Player Interaction**
- Player 1 hits ball left
- Player 3 hits ball down
- Player 2 boosts ball right
- Multiple collisions in sequence
✓ Expected: Ball responds correctly to multiple players

### 8.3 Performance Benchmarks

```
Target Metrics:
- Frame Rate: 60 FPS (16.67ms per frame)
- Input Latency: <33ms (2 frames max)
- Physics Update: <5ms per frame
- Camera Update: <1ms per frame
- Memory: <100MB steady state

Success Criteria:
- Consistently 60 FPS during gameplay
- No stutters on room transitions
- Smooth camera following
- No collision detection failures
```

---

## 9. SUCCESS CRITERIA FOR PHASE 1 COMPLETION

✓ All 5 systems implemented and integrated
✓ 3 players control with arrow keys + space boost
✓ Ball physics with friction, elasticity, speed clamping
✓ Player-ball collision response with momentum transfer
✓ Camera soft-follows ball with 0.1 lerp factor
✓ 5 rooms loaded in correct cross layout
✓ Goal zones detect and score correctly
✓ Room transitions work without freezing
✓ 60 FPS performance maintained
✓ No major physics bugs or clipping issues
✓ Code documented with class/method descriptions
✓ Gameplay feels like air hockey (smooth, responsive, fun)

---

**Next Phase:** PHASE 2 - Scoring System, UI, Sound (Week 2)
**Start Implementation:** Use BMAD_PHASE1_QUICK_START.md STEP 1 Prompt
