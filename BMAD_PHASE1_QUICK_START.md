# 🚀 PHASE 1 QUICK START - Kopier & Paste Prompts

Verwende diese Prompts direkt mit BMAD Agents in VS Code Copilot.

---

## 📋 SCHRITT 1: Architektur Design (Tag 1)

Kopiere diesen Prompt und füge ihn in Copilot ein:

```
@bmad-agent-architect "Design Phase 1 architecture for Projectyle (3-player air hockey):

GAME: 5-room cross-shaped layout. Central room has 4 goals (top/bottom/left/right). 
3 players defend their own goal and attack 2 opponent goals.

PHASE 1 GOAL: Build 4 core systems that work together:
1. RoomManager - Load/manage 5 rooms (800x600 each), connected via doors
2. PlayerManager - 3 players, arrow key movement, auto-rotate to ball, space=boost
3. Ball Physics - Friction 0.98, elasticity 0.85, max 600 px/sec, wall bouncing
4. CameraController - Soft-follow camera (lerp 0.1) tracking ball within room

DELIVERABLES:
- System architecture diagram (ASCII art OK)
- Class structure with key methods
- Signal/event flow diagram
- Physics formulas for ball movement
- Room data structure (5 rooms + doors)
- Implementation order & dependencies

CONSTRAINTS: Godot 4.7.2, GDScript, Physics2D, 60 FPS target

PROVIDE: Complete architecture design ready for 4 parallel developer teams"
```

**Ergebnis**: Architecture-Dokument mit Klassendiagrammen

---

## 🏢 SCHRITT 2: RoomManager Implementierung (Tag 2)

```
@bmad-agent-dev "Implement RoomManager.gd for Projectyle Phase 1:

GAME SETUP:
- 5 rooms in cross layout: CENTER, TOP, BOTTOM, LEFT, RIGHT
- Each room: 800x600 pixels
- Rooms connected via doors (doorways between rooms)

ROOM MANAGER TASKS:
1. Load all 5 rooms on startup
2. Track current active room
3. Handle ball crossing room boundaries
4. Render correct room to camera

CLASSES NEEDED:
Room.gd:
  - room_id (1-5), name, position (global coords)
  - connections {top: room_id, bottom: room_id, left: room_id, right: room_id}
  - goal_zones[] (array of goal positions/sizes)
  - walls[] (room boundaries)
  - is_point_in_room(pos) -> bool

RoomManager.gd (autoload singleton):
  - rooms[] array of all 5 Room instances
  - current_room_id
  - _ready() -> initialize all 5 rooms
  - get_room(id) -> Room
  - transition_to_room(id) -> void (switch current room)
  - check_room_transition(ball_pos) -> new_room_id or null

ROOM DATA (from room_data.json):
{
  'center': {'id': 1, 'position': (0, 0), 'goals': [(400,0), (800,400), (400,600), (0,400)]},
  'top': {'id': 2, 'position': (0, -600), 'doors': [center_bottom]},
  'bottom': {'id': 3, 'position': (0, 600), 'doors': [center_top]},
  'left': {'id': 4, 'position': (-800, 0), 'doors': [center_right]},
  'right': {'id': 5, 'position': (800, 0), 'doors': [center_left]}
}

TESTING:
- Verify all 5 rooms load
- Print room transitions when ball crosses boundary
- Confirm goal zones positioned correctly

PROVIDE: Complete RoomManager.gd and Room.gd classes, ready to test"
```

**Nach Implementierung**:
```
@bmad-code-review "Review my RoomManager.gd and Room.gd for:
- Correct room layout (cross pattern)
- Proper door/boundary detection
- Edge cases (ball at exact boundary)
- Performance (should be instant)"
```

---

## 🎮 SCHRITT 3: Player System (Tag 3)

```
@bmad-agent-dev "Implement Player.gd and PlayerManager.gd for Projectyle Phase 1:

PLAYER SYSTEM:
3 independent players, each controlled separately.
Player 1 (Top): Arrow Keys + Space, spawns at center-top
Player 2 (Right): Arrow Keys + Space, spawns at center-right  
Player 3 (Left): Arrow Keys + Space, spawns at center-left

PLAYER PROPERTIES:
- player_id (1, 2, or 3)
- position (x, y)
- velocity (vx, vy) 
- rotation (direction facing)
- color (Red, Blue, Green)

PLAYER METHODS:
- _process(delta) - Update position based on input
- handle_input() - Read arrow keys + space
- move(direction) - Move at 400 px/sec
- rotate_to_ball(ball_pos) - Always face ball
- boost(ball_pos) - Accelerate 2x toward ball for 0.1s
- get_collision_box() -> Rect2 (for collision detection)

PLAYER MANAGER (coordinates all 3):
- players[] = [Player1, Player2, Player3]
- spawn_players() -> Initialize all 3 at start positions
- update_all(delta) -> Call _process on each player
- get_player(id) -> Player

INPUT MAPPING (single keyboard for testing):
- Arrow Keys: Move any player (test one at a time)
- Space: Boost any player

START POSITIONS (in CENTER room):
- Player 1: (400, 100) - top center
- Player 2: (700, 300) - right center  
- Player 3: (100, 300) - left center

CONSTRAINTS:
- Movement: 400 px/sec max
- Cannot exit room (clamp to boundaries)
- Rotation instant (always face ball)
- Collision: Players don't collide with walls (stop at boundary)

TESTING:
- 1 player can move with arrows
- 1 player rotates to face ball
- Boost accelerates toward ball
- Multiple players don't interfere

PROVIDE: Player.gd and PlayerManager.gd, ready to integrate with ball system"
```

**Nach Implementierung**:
```
@bmad-code-review "Review my Player.gd for:
- Smooth movement (not snappy)
- Correct rotation toward ball
- Boost applying correct force
- Boundary collision working"
```

---

## ⚽ SCHRITT 4: Ball Physics (Tag 4)

```
@bmad-agent-dev "Implement Ball.gd with physics engine for Projectyle Phase 1:

BALL SYSTEM:
Realistic air hockey ball with friction, elasticity, and player collisions.

BALL PROPERTIES:
- position (x, y)
- velocity (vx, vy)
- radius: 8 pixels
- mass: 1.0
- friction: 0.98 per frame (slows down)
- elasticity: 0.85 (bounces)
- max_speed: 600 px/sec

BALL METHODS:
- _process(delta) - Update position and physics
- apply_force(fx, fy) - Apply impulse from player
- collide_with_wall(wall_normal) - Bounce elastically
- collide_with_player(player_vel) - Transfer momentum
- apply_friction() - Multiply velocity by 0.98
- clamp_speed() - Ensure max_speed not exceeded
- transition_room(direction) - Switch rooms when crossing boundary

PHYSICS FORMULAS:

1. Each frame update position:
   position += velocity * delta

2. Apply friction each frame:
   velocity *= 0.98

3. When player pushes ball:
   velocity += player_velocity * 0.5

4. When ball hits wall:
   velocity = reflect(velocity, wall_normal) * 0.85

5. Speed clamping:
   if velocity.length() > 600:
     velocity = velocity.normalized() * 600

ROOM TRANSITIONS:
If ball.x < 0 -> transition to LEFT room, set ball.x = 800
If ball.x > 800 -> transition to RIGHT room, set ball.x = 0
If ball.y < 0 -> transition to TOP room, set ball.y = 600
If ball.y > 600 -> transition to BOTTOM room, set ball.y = 0

START POSITION: (400, 300) = center of CENTER room

TESTING:
- Ball starts at rest
- Ball slows down (friction visible)
- Bounces elastically off walls
- Player can push ball
- Max speed respected
- Room transitions work

PROVIDE: Ball.gd class with complete physics implementation, ready to test"
```

**Nach Implementierung**:
```
@bmad-code-review "Review my Ball.gd physics for:
- Friction calculations correct (0.98 per frame)
- Elasticity working (bounces)
- Momentum transfer from players accurate
- Max speed limiting works
- Room transition edge cases handled"
```

---

## 📷 SCHRITT 5: Camera System (Tag 5)

```
@bmad-agent-dev "Implement CameraController.gd for soft-follow camera in Projectyle:

CAMERA SYSTEM:
Smooth camera that follows ball but stays within room boundaries.

CAMERA PROPERTIES:
- follow_speed: 0.1 (10% closer to ball each frame)
- target: Ball position
- bounds: Current room boundaries

CAMERA MATH - Soft Follow (Lerp):
camera_position = lerp(camera_position, ball_position, 0.1)
Meaning: Each frame, camera moves 10% toward ball (smooth, not snappy)

CAMERA METHODS:
- _ready() - Setup Camera2D node
- _process(delta) - Update camera position
- set_target(ball) - Set ball as follow target
- soft_follow(target, follow_speed) - Lerp toward target
- clamp_to_room_bounds(pos, room) -> pos - Keep within room

CLAMPING TO ROOM:
camera.x = clamp(camera.x, room.left + 400, room.right - 400)
camera.y = clamp(camera.y, room.top + 300, room.bottom - 300)
(400 = screen_width/2, 300 = screen_height/2)

CAMERA SETTINGS:
- Initial zoom: 1.0
- Screen size: 800x600 (from project.godot)
- Smooth enabled

TESTING:
- Camera follows ball smoothly (not jumpy)
- Camera doesn't go outside room
- When ball transitions rooms, camera follows

PROVIDE: CameraController.gd ready to integrate with main scene"
```

**Nach Implementierung**:
```
@bmad-code-review "Review my CameraController.gd for:
- Smooth follow motion (not snappy or delayed)
- Correctly clamped to room boundaries
- Handles room transitions smoothly"
```

---

## 🎯 SCHRITT 6: Integration & Testing (Tag 6)

```
@bmad-agent-dev "Create GameManager.gd and test scene for Projectyle Phase 1 integration:

INTEGRATION REQUIREMENTS:

GameManager.gd (Main Controller):
- Instantiate: RoomManager, PlayerManager, Ball, CameraController
- In _ready(): Initialize all systems
- In _process(delta): Execute game loop in correct order:
  1. PlayerManager.update(delta) - Handle input
  2. Ball.update(delta) - Update physics
  3. Check_collisions() - Ball vs walls, ball vs players
  4. Handle_room_transitions() - If ball crossed boundary
  5. CameraController.update(delta) - Follow ball
  
Signals/Events between systems (loose coupling):
- When ball created, tell camera to follow it
- When ball transitions room, tell RoomManager
- When player input detected, apply to ball

TEST SCENE (main.tscn):
- Load CENTER room
- Spawn 3 players at start positions
- Spawn ball at center
- Attach camera to follow ball
- Simple 2D graphics (circles/rectangles, no assets needed)

TESTING CHECKLIST:
✓ Game starts without errors
✓ 3 players visible and moveable with arrow keys
✓ Ball bounces when player pushes
✓ Camera follows ball smoothly
✓ All systems communicate
✓ 60+ FPS performance
✓ No memory leaks after 5 minutes of gameplay

DEBUG OUTPUT (print statements):
- Player positions each frame
- Ball velocity and position
- Room transitions logged
- Input events logged

PROVIDE: 
1. GameManager.gd (orchestrator)
2. main.tscn scene ready to run
3. Debug output configuration"
```

**Nach Integration**:
```
@bmad-qa "Create automated tests for Projectyle Phase 1:
- RoomManager: All 5 rooms load correctly
- PlayerManager: 3 players move and rotate
- Ball: Physics calculations accurate (friction, elasticity)
- Camera: Follows ball within boundaries
- Integration: All systems work together without errors
- Performance: Runs at 60+ FPS"
```

---

## ✅ VERWENDUNG - Schritt für Schritt

### **Voraussetzungen**:
1. VS Code geöffnet mit Projectyle Folder
2. GitHub Copilot aktiviert
3. Godot 4.7.2 installiert (zum Testen)

### **Workflow** (6 Tage):

**Tag 1 - Montag**
```
1. Kopiere SCHRITT 1 Prompt
2. Paste in Copilot: @bmad-agent-architect [Prompt]
3. Warte auf Design-Dokument
4. Speichere als PHASE1_ARCHITECTURE.md
5. Lese alles sorgfältig durch
```

**Tag 2 - Dienstag**
```
1. Kopiere SCHRITT 2 Prompt
2. Paste in Copilot: @bmad-agent-dev [Prompt]
3. Erhalte RoomManager.gd Code
4. Erstelle scripts/core/room_manager.gd
5. Paste Code
6. Teste: scripts/core/room.gd auch erstellen
7. Run Code Review Prompt
```

**Tag 3 - Mittwoch**
```
1. SCHRITT 3 Prompt für PlayerManager
2. Erstelle scripts/player/player.gd
3. Erstelle scripts/player/player_manager.gd
4. Run Code Review
```

**Tag 4 - Donnerstag**
```
1. SCHRITT 4 Prompt für Ball Physics
2. Erstelle scripts/ball/ball.gd
3. Run Code Review
```

**Tag 5 - Freitag**
```
1. SCHRITT 5 Prompt für Camera
2. Erstelle scripts/camera/camera_controller.gd
3. Run Code Review
```

**Tag 6 - Samstag**
```
1. SCHRITT 6 Prompt für GameManager
2. Erstelle scripts/core/game_manager.gd
3. Erstelle scenes/main.tscn
4. Run QA Test Generation
5. TEST! Spielen mit 1-3 Spielern
```

---

## 🎉 Am Ende von Phase 1

Hast du:
- ✅ 5-room system (Räume laden/wechseln)
- ✅ 3-player system (Bewegung + Input)
- ✅ Ball physics (Reibung, Elastizität, Kollisionen)
- ✅ Soft-follow camera
- ✅ Game läuft 60+ FPS
- ✅ Alles funktioniert zusammen

Nächste: **Phase 2** (Goals, Scoring, Room-Übergänge)

---

**Viel Erfolg! 🚀🎮**
