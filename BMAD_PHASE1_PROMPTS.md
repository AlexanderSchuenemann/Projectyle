# BMAD Phase 1 Implementierungs-Prompt für Projectyle

Verwende diesen Prompt mit BMAD Agents, um Phase 1 (Foundation & Core Systems) umzusetzen.

---

## 🎯 Komplett-Prompt für Phase 1 (Kopier & Paste)

```
@bmad-agent-architect "Design the Phase 1 architecture for Projectyle:

GAME OVERVIEW:
- 3-Player Air Hockey game in 5 interconnected rooms (cross-shaped layout)
- Central room: 4 goals (top, right, left, bottom)
- Side rooms: 1 goal each
- Each player defends one goal zone

PHASE 1 GOALS (Foundation):
Build 4 core systems that work together:
1. RoomManager - Load and manage 5 rooms in cross layout
2. PlayerManager - Control 3 players with arrow keys + space
3. Ball Physics - Simulate ball with friction, elasticity, collisions
4. Camera Controller - Soft-follow camera tracking ball

SYSTEM REQUIREMENTS:
- Room Layout: 800x600 pixels each, connected via doors
- Player Movement: 400 px/sec with arrow keys
- Player Auto-Rotation: Always face toward ball
- Boost System: Space key accelerates toward ball
- Ball Physics: Friction 0.98/frame, elasticity 0.85, max 600 px/sec
- Camera: Soft-follow with lerp(0.1) factor

DELIVERABLES NEEDED:
1. Architecture diagram showing 4 systems and their interactions
2. Class structure for GameManager, RoomManager, Player, Ball, CameraController
3. Event/Signal flow between systems
4. Physics formulas for ball movement
5. Room data structure (how 5 rooms are configured)
6. Implementation order and dependencies

CONSTRAINTS:
- Godot 4.7.2 (GDScript)
- Physics2D for ball system
- No external packages initially
- Target: 60 FPS performance

Please provide:
1. Detailed architecture diagram (ASCII or pseudocode)
2. Class structure with key methods
3. Signal/event flow
4. Data structures (Room, Player, Ball)
5. Implementation checklist
6. Potential edge cases to consider"
```

---

## 🔧 Workflow nach Phase 1 Design

Nach der Architektur folgen diese Prompts nacheinander:

### Schritt 2: RoomManager Implementierung
```
@bmad-agent-dev "Implement RoomManager.gd for Projectyle Phase 1:

REQUIREMENTS:
- Load 5 rooms in cross-shaped layout (top, bottom, left, right, center)
- Room class: position, connections, goal zones
- RoomManager responsibilities:
  * Initialize all 5 rooms
  * Track current room
  * Handle room transitions (when ball crosses boundary)
  * Render correct room to camera

DATA STRUCTURE:
Room data should contain:
- room_id (1-5)
- room_name (CENTER, TOP, BOTTOM, LEFT, RIGHT)
- position (global coordinates)
- connections (which rooms connect via doors)
- goal_zones (positions and sizes for each goal)
- walls (boundary collision)

STARTING CODE:
Create RoomManager.gd as autoload singleton with:
- _ready() - Initialize all 5 rooms
- get_room(id) - Get room by ID
- get_current_room() - Get active room
- transition_room(new_room_id) - Switch rooms
- _draw_room(room) - Render room

Include a Room.gd class with:
- room_id, name, position
- connections[], goal_zones[]
- is_point_in_room(position) - Check if point is inside

Also create room_data.json with all 5 room configurations.

TESTING:
Print statements to verify:
- All 5 rooms load on startup
- Room transitions work correctly
- Goal zones are positioned correctly per room"
```

### Schritt 3: Player System Implementierung
```
@bmad-agent-dev "Implement Player.gd and PlayerManager.gd for Projectyle Phase 1:

PLAYER SYSTEM REQUIREMENTS:

Player.gd - Individual player:
- player_id (1, 2, or 3)
- player_color (Red, Blue, Green)
- position (current x, y)
- velocity (current speed)
- rotation (direction facing)
- input_direction (from arrow keys)
- boost_active (space key pressed)

Methods needed:
- _ready() - Initialize player
- _process(delta) - Update position and rotation
- move(direction) - Handle arrow key movement
- rotate_to_ball(ball_position) - Auto-rotation toward ball
- boost(ball_position) - Apply impulse toward ball
- get_bounds() - Return collision box

PlayerManager.gd - Manages all 3 players:
- player1, player2, player3 (Player instances)
- input_map (which keys control which player)
- spawn_players() - Create 3 players at starting positions
- update_all(delta) - Update all players each frame
- get_player(id) - Get player by ID

STARTING POSITIONS:
- Player 1 (Top): center-top of CENTER room
- Player 2 (Right): center-right of CENTER room
- Player 3 (Left): center-left of CENTER room

INPUT MAPPING:
- Player 1: Arrow Keys (↑↓←→) + Space
- Player 2: WASD + Q (or same arrows if single keyboard testing)
- Player 3: IJKL + U (or same arrows if single keyboard testing)

PHYSICS PARAMETERS:
- Movement speed: 400 px/sec
- Max velocity: same as ball (600 px/sec)
- Rotation speed: instant (always face ball)
- Boost impulse: accelerate 2x toward ball for 0.1 seconds

COLLISION:
- Players cannot overlap with walls
- Players wrap around room edges (exit top = enter bottom, etc.)

TESTING:
Create a simple scene with:
- 1 dummy ball at center
- 3 players that can move and rotate toward ball
- Verify: movement smooth, rotation instant toward ball"
```

### Schritt 4: Ball Physics Implementierung
```
@bmad-agent-dev "Implement Ball.gd and physics system for Projectyle Phase 1:

BALL SYSTEM REQUIREMENTS:

Ball.gd - Ball physics:
- position (x, y)
- velocity (vx, vy)
- radius (8-10 pixels)
- mass (1.0 unit)
- friction (0.98 per frame)
- elasticity (0.85 bounce)
- max_speed (600 px/sec)

Methods needed:
- _ready() - Initialize ball at center
- _process(delta) - Update position and physics
- apply_force(force_vector) - Apply impulse from player
- collide_wall(wall_normal) - Bounce off walls
- collide_player(player_velocity) - Transfer momentum from player
- apply_friction() - Slow down each frame
- clamp_speed() - Ensure max speed not exceeded
- get_position() - Return current position

PHYSICS FORMULAS:

1. Friction each frame:
   velocity = velocity * 0.98

2. Speed clamping:
   speed = velocity.length()
   if speed > max_speed:
     velocity = velocity.normalized() * max_speed

3. Wall collision (perfect elastic):
   velocity_new = velocity - 2 * dot(velocity, wall_normal) * wall_normal
   velocity_new = velocity_new * elasticity

4. Player collision (momentum transfer):
   ball_velocity += player_velocity * 0.5
   (player transfers half their momentum to ball)

5. Movement:
   position += velocity * delta

ROOM TRANSITIONS:
- If ball.x < room.left_edge, switch to LEFT room
- If ball.x > room.right_edge, switch to RIGHT room
- If ball.y < room.top_edge, switch to TOP room
- If ball.y > room.bottom_edge, switch to BOTTOM room
- Adjust position: position.x = room.width if came from left, etc.

TESTING:
Create scene with:
- 1 ball at center
- 4 walls
- 1 player that can push ball
Verify:
- Ball moves smooth
- Ball slows down (friction)
- Ball bounces off walls elastically
- Player can push ball
- Ball respects max speed"
```

### Schritt 5: Camera System Implementierung
```
@bmad-agent-dev "Implement CameraController.gd for Projectyle Phase 1:

CAMERA REQUIREMENTS:

CameraController.gd - Soft-follow camera:
- target_position (ball position)
- current_position (camera position)
- follow_speed (0.1 = 10% per frame)
- room_bounds (keep camera within current room)

Methods needed:
- _ready() - Setup Camera2D
- _process(delta) - Update camera position
- set_target(ball_position) - Set ball as follow target
- soft_follow(target, speed) - Smooth lerp movement
- clamp_to_room_bounds(position) - Ensure within room

CAMERA MATH:

Soft-follow formula (Lerp):
camera_position = lerp(camera_position, ball_position, 0.1)
(Each frame: 10% closer to ball, 90% of previous position)

Clamping to room:
camera_x = clamp(camera_x, room.left + screen_width/2, room.right - screen_width/2)
camera_y = clamp(camera_y, room.top + screen_height/2, room.bottom - screen_height/2)

CAMERA SETTINGS:
- Screen size: 800x600 (from project settings)
- Zoom: 1.0 (normal)
- Smooth follow enabled

INTEGRATION:
- Camera follows ball smoothly
- Camera respects room boundaries
- When ball transitions rooms, camera follows

TESTING:
Scene with:
- 1 ball moving around
- 1 camera following ball
Verify:
- Camera follows ball with smooth motion (not snappy)
- Camera doesn't exceed room boundaries
- Transition feels smooth"
```

### Schritt 6: Integration & Testing
```
@bmad-agent-dev "Integrate Phase 1 systems and create test scene for Projectyle:

INTEGRATION REQUIREMENTS:

GameManager.gd (Main Controller):
- Instantiate RoomManager, PlayerManager, Ball, CameraController
- In _ready(): Initialize all systems
- In _process(delta): Update all systems in correct order:
  1. PlayerManager.update() - Handle input
  2. Ball.update() - Update physics
  3. Check collisions between ball and players
  4. Check collisions between ball and walls
  5. CameraController.update() - Follow ball
  6. Update room transitions if needed
- Signal communication between systems

TEST SCENE (main.tscn):
- Load CENTER room
- Spawn 3 players at start positions
- Spawn 1 ball at center
- Attach camera to follow ball
- Simple 2D graphics (circles for ball/players, rectangles for rooms)

TESTING CHECKLIST:
✓ Game starts without errors
✓ 3 players visible and can move with arrow keys
✓ Ball bounces when player pushes it
✓ Camera follows ball smoothly
✓ All systems communicate correctly
✓ Game runs at 60+ FPS
✓ No memory leaks after 5 minutes

PRINT STATEMENTS for debugging:
- Player position/rotation each frame
- Ball position/velocity each frame
- Room transitions logged
- Input events logged"
```

---

## 🚀 Nutzung der Prompts

### **Option A: Schritt für Schritt (Empfohlen)**
```bash
# Tag 1: Architecture Design
@bmad-agent-architect [Prompt 1]

# Tag 2: RoomManager
@bmad-agent-dev [Prompt 2]
# Nach Implementierung:
@bmad-code-review "Review my RoomManager.gd for bugs and optimization"

# Tag 3: Player System
@bmad-agent-dev [Prompt 3]
@bmad-code-review "Review my Player.gd and PlayerManager.gd"

# Tag 4: Ball Physics
@bmad-agent-dev [Prompt 4]
@bmad-code-review "Review my Ball.gd physics calculations"

# Tag 5: Camera
@bmad-agent-dev [Prompt 5]
@bmad-code-review "Review my CameraController.gd"

# Tag 6: Integration
@bmad-agent-dev [Prompt 6]
@bmad-qa "Create tests for Phase 1 systems integration"
```

### **Option B: Alles auf einmal**
```bash
# Für erfahrene Entwickler:
@bmad-agent-dev "Implement complete Phase 1 for Projectyle:
[Kombiniere alle 5 Prompts 2-6 oben]"
```

---

## 📋 Checkliste für Phase 1 Completion

- [ ] RoomManager.gd erstellt und teste
  - [ ] 5 Räume laden
  - [ ] Raum-Übergänge funktionieren
  - [ ] Goal-Zonen positioniert

- [ ] Player.gd erstellt und getestet
  - [ ] 3 Spieler beweglich mit Pfeiltasten
  - [ ] Auto-Rotation zum Ball funktioniert
  - [ ] Boost mit Space funktioniert

- [ ] Ball.gd erstellt und getestet
  - [ ] Ball bewegt sich realistisch
  - [ ] Reibung funktioniert
  - [ ] Wandkollisionen funktionieren
  - [ ] Spieler können Ball schieben

- [ ] CameraController.gd erstellt und getestet
  - [ ] Kamera folgt Ball weich
  - [ ] Kamera respektiert Raum-Grenzen

- [ ] Integration in GameManager.gd
  - [ ] Alle Systeme kommunizieren
  - [ ] Game läuft 60+ FPS
  - [ ] Keine Fehler oder Memory Leaks

---

## 💡 Tips für erfolgreiche Implementierung

1. **Mit RoomManager starten** - Basis für alles andere
2. **Häufig testen** - Nach jedem System ein Test-Scene
3. **Print-Statements nutzen** - Zum Debuggen sehr hilfreich
4. **Git commits** - Nach jedem System committen
5. **Code Review nutzen** - @bmad-code-review nach jedem System
6. **Iterieren** - Erst funktioniert, dann optimieren

---

**Version**: 1.0  
**Für Projectyle Phase 1 Ready für Implementierung**
