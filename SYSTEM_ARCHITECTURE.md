# 🏗️ Projectyle - System Architecture

## Systemübersicht

```
┌─────────────────────────────────────────────────────────────────┐
│                      PROJECTYLE GAME ENGINE                     │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ┌──────────────┐    ┌──────────────┐    ┌──────────────┐      │
│  │ Game Manager │◄───┤ State Manager│────┤ Room Manager │      │
│  └──────────────┘    └──────────────┘    └──────────────┘      │
│         ▲                    ▲                    ▲              │
│         │                    │                    │              │
│         │                ┌───────────────────────┴──────┐        │
│         │                │                               │       │
│    ┌────┴─────────┐  ┌──▼────────┐  ┌────────────┐  ┌──▼──────┐│
│    │ Input System │  │Player     │  │Ball Physics│  │Room     ││
│    └──────────────┘  │Manager    │  │  Engine    │  │Network  ││
│                      └───────────┘  └────────────┘  └─────────┘│
│                                                                   │
│    ┌───────────────┐  ┌──────────────┐  ┌──────────────┐       │
│    │ Camera        │  │ Scoring      │  │ Goal         │       │
│    │ Controller    │  │ System       │  │ Detector     │       │
│    └───────────────┘  └──────────────┘  └──────────────┘       │
│                                                                   │
│    ┌───────────────┐  ┌──────────────┐  ┌──────────────┐       │
│    │ Audio Manager │  │ Effect       │  │ UI Manager   │       │
│    │               │  │ Manager      │  │              │       │
│    └───────────────┘  └──────────────┘  └──────────────┘       │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🎯 Kern-Systeme

### 1. GameManager (Hauptkontroller)

**Verantwortung**: Orchestrierung aller Systeme

```gdscript
class_name GameManager
extends Node

# Manager-Referenzen
var state_manager: GameStateManager
var room_manager: RoomManager
var player_manager: PlayerManager
var ball: Ball
var camera_controller: CameraController
var scoring_system: ScoringSystem
var audio_manager: AudioManager
var ui_manager: UIManager

# Lifecycle
func _ready():
    # Alle Systeme initialisieren
    # Erste Szene laden
    # Spiel starten
    
func _process(delta):
    # Update aller Manager
    # Spiel-Logik
    
func _input(event):
    # Input an Player-Manager weitergeben
```

**Schnittstellen**:
- Stellt Referenzen zu allen anderen Systemen bereit
- Orches­triert Spielfluss
- Handhabt Übergänge zwischen Zustängen

---

### 2. GameStateManager (Zustands-Verwaltung)

**Zustände**:
```
Menu → Countdown → Playing → (GoalScored)* → GameOver → Menu
                      ▲                           │
                      └───────────── Paused ◄─────┘
```

**Zustandslogik**:
```gdscript
enum GameState {
    MENU,
    COUNTDOWN,
    PLAYING,
    PAUSED,
    GOAL_SCORED,
    GAME_OVER
}

class_name GameStateManager
extends Node

var current_state: GameState = GameState.MENU

func change_state(new_state: GameState):
    exit_state(current_state)
    current_state = new_state
    enter_state(new_state)

func enter_state(state: GameState):
    match state:
        GameState.MENU:
            show_menu()
        GameState.PLAYING:
            start_game()
        # ... etc
```

---

### 3. RoomManager (Raum-Verwaltung)

**Struktur**:
```
Room Layout (5 Räume als Kreuz):
        
        [ROOM_TOP]
           │
           │
[ROOM_LEFT]─[ROOM_CENTER]─[ROOM_RIGHT]
           │
           │
        [ROOM_BOTTOM]
```

**Raum-Verbindungen**:
```gdscript
class_name RoomManager
extends Node2D

var rooms: Dictionary = {
    "center": null,
    "top": null,
    "right": null,
    "bottom": null,
    "left": null
}

var current_room: Room

func get_adjacent_rooms(room_id: String) -> Array:
    # Gibt alle angrenzenden Räume zurück
    # z.B. center → [top, right, bottom, left]
    
func transition_to_room(room_id: String):
    # Raum-Wechsel-Logik
    # Spieler-Position updaten
    # Kamera-Ziel setzen
```

**Raum-Objekt**:
```gdscript
class_name Room
extends Node2D

var room_id: String  # "center", "top", etc.
var size: Vector2 = Vector2(800, 600)
var bounds: Rect2    # Spielfeld-Grenzen
var doors: Array = []  # Verbindungen zu anderen Räumen
var goals: Array = []  # Tor-Zonen in diesem Raum

func contains_point(point: Vector2) -> bool:
    return bounds.has_point(point)
```

---

### 4. PlayerManager (Spieler-Verwaltung)

**3 Spieler**:
```gdscript
class_name PlayerManager
extends Node

var players: Array[Player] = []  # 3 Players

func _ready():
    create_player(0, PlayerColor.RED)    # Oben
    create_player(1, PlayerColor.BLUE)   # Rechts
    create_player(2, PlayerColor.GREEN)  # Links

func get_player(id: int) -> Player:
    return players[id]

func update_all(delta: float):
    for player in players:
        player.update(delta)
```

---

### 5. Player (Spieler-Klasse)

**Eigenschaften**:
```gdscript
class_name Player
extends CharacterBody2D

var player_id: int
var player_color: Color
var position: Vector2
var target_position: Vector2  # Input-Ziel
var rotation_to_ball: float    # Rotation zum Ball

# Input-Handling
func _process(delta):
    handle_input()
    move_to_target(delta)
    face_ball()
    
func handle_input():
    var input = Input.get_vector("ui_left", "ui_right", 
                                 "ui_up", "ui_down")
    target_position = position + input.normalized() * speed * get_physics_process_delta_time()
    
    if Input.is_action_just_pressed("ui_select"):  # Space
        perform_boost()
        
func face_ball():
    # Spieler dreht sich automatisch zum Ball
    var ball_pos = GameManager.ball.position
    rotation = (ball_pos - position).angle()
    
func perform_boost():
    # Impuls in Richtung Ball
    velocity += (GameManager.ball.position - position).normalized() * boost_power
```

---

### 6. Ball (Ball-Physik)

**Eigenschaften**:
```gdscript
class_name Ball
extends CharacterBody2D

var velocity: Vector2 = Vector2.ZERO
var radius: float = 8.0
var mass: float = 1.0
var friction: float = 0.98  # Reibung pro Frame
var elasticity: float = 0.85  # Elastizität bei Wandkollision
var max_speed: float = 600.0

func _process(delta):
    apply_physics(delta)
    check_collisions()
    update_position(delta)
    check_room_transition()
    
func apply_physics(delta):
    # Reibung anwenden
    velocity *= friction
    
    # Maximalgeschwindigkeit begrenzen
    if velocity.length() > max_speed:
        velocity = velocity.normalized() * max_speed
        
func check_collisions():
    # Wandkollisionen
    if position.x - radius < 0 or position.x + radius > room_size.x:
        velocity.x *= -elasticity
        
    if position.y - radius < 0 or position.y + radius > room_size.y:
        velocity.y *= -elasticity
        
    # Spieler-Kollisionen
    for player in GameManager.player_manager.players:
        check_player_collision(player)
```

---

### 7. BallPhysicsEngine

**Feinabstimmung der Physik**:
```gdscript
class_name BallPhysicsEngine
extends Node

# Physics-Konstanten
var gravity: Vector2 = Vector2(0, 0)  # Kein Gravity (Tabletop)
var friction_coefficient: float = 0.02
var wall_elasticity: float = 0.85
var player_elasticity: float = 0.9

func apply_wall_collision(ball: Ball, wall_normal: Vector2):
    # Reflect velocity over wall normal
    ball.velocity = ball.velocity.reflect(wall_normal) * wall_elasticity
    
func apply_player_collision(ball: Ball, player: Player):
    # Ball abstoßen in Richtung von Spieler
    var direction = (ball.position - player.position).normalized()
    var impact_speed = player.boost_active ? player.boost_power : player.base_hit_power
    ball.velocity = direction * impact_speed
```

---

### 8. GoalDetector (Tor-Erkennung)

**Tor-Zonen pro Raum**:
```gdscript
class_name GoalDetector
extends Area2D

var goal_id: String  # "center_top", "top_top", etc.
var scoring_team: int  # Welches Team verteidigt
var is_active: bool = true

func _on_area_entered(area):
    if area.is_in_group("ball"):
        var ball = area
        # Tor erkannt
        GameManager.scoring_system.score_goal(
            ball.last_player_id,  # Wer hat geschossen?
            scoring_team          # Wer hat das Tor?
        )
        reset_ball()
```

---

### 9. ScoringSystem (Scoring)

**Score-Verwaltung**:
```gdscript
class_name ScoringSystem
extends Node

var scores: Dictionary = {
    0: 0,  # Player 1 Score
    1: 0,  # Player 2 Score
    2: 0   # Player 3 Score
}

var winning_score: int = 10

func score_goal(scorer_id: int, defender_id: int):
    scores[scorer_id] += 1
    GameManager.ui_manager.update_score(scores)
    GameManager.audio_manager.play_goal_sound()
    
    if scores[scorer_id] >= winning_score:
        GameManager.state_manager.change_state(GameState.GAME_OVER)
        GameManager.state_manager.set_winner(scorer_id)
```

---

### 10. CameraController (Kamera)

**Soft-Follow Algorithmus**:
```gdscript
class_name CameraController
extends Camera2D

var follow_speed: float = 0.1  # Softness-Faktor
var current_room: Room

func _process(delta):
    if GameManager.ball:
        var target = GameManager.ball.position
        global_position = global_position.lerp(target, follow_speed)
        clamp_to_room(current_room)

func clamp_to_room(room: Room):
    # Kamera bleibt im Raum
    var bounds = room.bounds
    global_position.x = clamp(global_position.x, 
        bounds.position.x, bounds.position.x + bounds.size.x)
    global_position.y = clamp(global_position.y, 
        bounds.position.y, bounds.position.y + bounds.size.y)
```

---

### 11. UIManager (Benutzeroberfläche)

**HUD-Elemente**:
```gdscript
class_name UIManager
extends CanvasLayer

var score_display: ScoreDisplay
var game_state_label: Label
var countdown_timer: Timer
var pause_menu: PauseMenu

func update_score(scores: Dictionary):
    score_display.update(scores)
    
func show_goal_animation():
    # "GOAL!" Nachricht mit Animation
    
func show_countdown(seconds: int):
    countdown_timer.show_countdown(seconds)
```

---

### 12. AudioManager (Audio)

**Sound-Verwaltung**:
```gdscript
class_name AudioManager
extends Node

var sfx_bus: AudioBus
var music_bus: AudioBus

func play_goal_sound():
    play_sfx("goal")
    
func play_hit_sound():
    play_sfx("hit")
    
func play_wall_bounce():
    play_sfx("bounce")
    
func play_game_music():
    play_music("gameplay_loop")
```

---

### 13. EffectManager (Effekte)

**Visuelle Effekte**:
```gdscript
class_name EffectManager
extends Node

func play_goal_effect(position: Vector2):
    # Partikel-Explosion
    # Screen-Shake
    # Farbige Blitze
    
func play_hit_effect(position: Vector2):
    # Kleine Partikel-Animation
    
func screen_shake(intensity: float, duration: float):
    # Bildschirm wackelt kurz
```

---

## 📊 Klassen-Diagramm

```
Node (Godot Base Class)
├── GameManager (Main Controller)
│   ├── GameStateManager
│   ├── RoomManager
│   │   └── Room (5x)
│   ├── PlayerManager
│   │   └── Player (3x)
│   ├── Ball
│   ├── CameraController
│   ├── ScoringSystem
│   ├── AudioManager
│   ├── UIManager
│   │   ├── ScoreDisplay
│   │   ├── PauseMenu
│   │   └── GameOverScreen
│   └── EffectManager
│       └── ParticleSystem

Utility Classes
├── BallPhysicsEngine
├── GoalDetector (5x, ein pro Tor)
└── DifficultyManager
```

---

## 🔄 Interaktionsfluss

### Spieler-Input → Ball-Bewegung → Scoring

```
1. PlayerManager.handle_input()
   ↓
2. Player.perform_boost()
   ↓
3. Ball.apply_player_collision()
   ↓
4. Ball.update_position()
   ↓
5. GoalDetector.check_collision()
   ↓
6. ScoringSystem.score_goal()
   ↓
7. AudioManager.play_goal_sound()
   ↓
8. UIManager.update_score()
   ↓
9. Reset für nächsten Round
```

---

## 🌐 Kommunikations-Muster

### Singleton-Pattern für Manager
```gdscript
# In GameManager
static var instance: GameManager

func _ready():
    GameManager.instance = self
    
# Verwendung überall
GameManager.instance.ball.velocity = new_velocity
```

### Event-System (Optional)
```gdscript
# Signals für loose coupling
signal goal_scored(scorer_id: int, defender_id: int)
signal room_changed(new_room_id: String)
signal player_boosted(player_id: int)
```

---

## 🎯 Abhängigkeitsauflösung

| System | Hängt ab von |
|--------|-------------|
| PlayerManager | Input System |
| Ball | Physics Engine |
| CameraController | Ball Position |
| GoalDetector | Ball Position |
| ScoringSystem | GoalDetector |
| UIManager | ScoringSystem |
| AudioManager | GameStateManager |
| EffectManager | Scoring/Collision Events |

---

## 📝 Initialisierungs-Reihenfolge

```
1. GameManager._ready()
   ├─ RoomManager._ready()      # Räume laden
   ├─ PlayerManager._ready()    # Spieler erstellen
   ├─ Ball._ready()             # Ball in Mitte positionieren
   ├─ CameraController._ready() # Kamera auf Ball zeigen
   ├─ UIManager._ready()        # HUD initialisieren
   ├─ AudioManager._ready()     # Audio-Bus setup
   └─ GameStateManager._ready() # State auf MENU setzen
   
2. GameStateManager.change_state(COUNTDOWN)
   
3. Countdown läuft
   
4. GameStateManager.change_state(PLAYING)
   
5. Main Game Loop startet
```

---

## 🔧 Erweiterungspunkte

### Leicht erweiterbar:
- **Neue Räume**: Neue Room-Instanzen hinzufügen
- **Neue Spieler**: PlayerManager.create_player() aufrufen
- **Power-ups**: Neue GoalDetector-Typen
- **Schwierigkeitsgrade**: DifficultyManager Parameter ändern
- **Sound-Tracks**: AudioManager neue Musik hinzufügen

### Schwer erweiterbar:
- **Netzwerk-Multiplayer**: Würde Netzwerk-Schicht benötigen
- **3D-Grafik**: Würde Node3D statt Node2D benötigen
- **Mobile-Touch**: Input-System erweitern

---

**Version**: 1.0  
**Datum**: 27.11.2026  
**Status**: Architecture Design Complete  
**Next**: Implementierung Phase 1 starten
