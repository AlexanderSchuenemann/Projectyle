# PHASE 1 IMPLEMENTATION - UPDATED SPECIFICATIONS
## Neue Anforderungen & Dimensionen

### 🎯 AKTUALISIERTE SPIELER-ANFORDERUNGEN

**Alte Spezifikation:** 3 Spieler total (1 pro Team)
**NEUE Spezifikation:** 
- **8 Spieler pro Team** (3 Teams = 24 Spieler total)
- **5 Spieler pro Team aktiv** (1 pro Raum + 1 extra)
- **3 Spieler pro Team auf der Bank** (Reserven)

**Raum-Layout mit neuen Spielern:**
```
Zentraler Raum:
  Team 1 (oben):   1 Spieler im Raum
  Team 2 (rechts): 1 Spieler im Raum
  Team 3 (links):  1 Spieler im Raum
  
Nebenzimmer (jeweils):
  Team N: 1 Spieler im Raum
  
Auswechselzone (später Phase):
  Team N: 3 Reserven-Spieler
```

---

### 📏 DIMENSIONEN & SKALIERUNG

**Basis-Einheit:** Spieler-Radius = 1 Unit

**Abmessungen:**
```
Spieler-Radius:        R_player = 1 Unit (Durchmesser = 2)
Ball-Radius:           R_ball = 0.5 Unit (Durchmesser = 1, halb so groß)
Raum-Größe:            15 × Player-Dimension = 30 Units × 30 Units
  
Wenn Spieler = 20 Pixel Durchmesser:
  Spieler-Radius = 10 px
  Ball-Durchmesser = 10 px (halb so groß wie Durchmesser)
  Ball-Radius = 5 px
  Raum = 15 × 20 px = 300 × 300 px (skaliert auf 800×600 für Viewport)
```

**Godot-Implementierung (pixels):**
```gdscript
const PLAYER_RADIUS: float = 10.0        # 20px Durchmesser
const BALL_RADIUS: float = 5.0           # 10px Durchmesser (halb so groß)
const ROOM_SIZE: Vector2 = Vector2(800, 600)  # Viewport-Größe

# Spieler-Positionen relativ zu Raum-Center (400, 300)
# Team 1 (oben):  (400, 150)  - 150px oben von Mitte
# Team 2 (rechts): (550, 300) - 150px rechts von Mitte
# Team 3 (links):  (250, 300) - 150px links von Mitte
```

---

### 🏃 SPIELER-ATTRIBUTE SYSTEM

Jeder Spieler hat diese Attribute (beeinflussen Physik):

```gdscript
class PlayerAttributes:
    var mass: float = 1.0                 # 0.5 - 2.0 (leicht bis schwer)
    var acceleration: float = 400.0       # px/sec² Beschleunigung
    var friction: float = 0.95            # 0.90 - 0.99 (Reibung)
    var hardness: float = 0.85            # 0.70 - 1.0 (Kollisions-Elastizität)
    var arrow_speed: float = 400.0        # px/sec Pfeiltasten-Geschwindigkeit
    
    # Auswirkungen:
    # - mass: Beeinflusst Momentum-Transfer bei Kollisionen
    # - acceleration: Wie schnell der Spieler beschleunigt
    # - friction: Wie schnell der Spieler abbremst
    # - hardness: Wie elastic die Kollision mit Ball
    # - arrow_speed: Basis-Bewegungsgeschwindigkeit
```

**Beispiel-Spieler-Klassen:**
```
1. STRIKER (Angreifer)
   - Niedriger mass (0.7) → schneller
   - Höher acceleration (500) → schneller Zugriff auf Ball
   - Niedriger friction (0.90) → längerer Schwung
   - Höher hardness (0.95) → bessere Ballübertagung
   - Höher arrow_speed (450) → schneller Spieler

2. DEFENDER (Verteidiger)
   - Höher mass (1.5) → schwerer, stabilere Position
   - Normale acceleration (400)
   - Höher friction (0.98) → bessere Kontrolle
   - Höher hardness (0.90) → bessere Wandprall-Kontrolle
   - Normal arrow_speed (400)

3. GOALIE (Torwart)
   - Höchster mass (2.0) → maximale Stabilität
   - Normal acceleration (350)
   - Höchster friction (0.99) → maximale Kontrolle
   - Normal hardness (0.80)
   - Niedriger arrow_speed (350) → bewegt sich weniger
```

---

### ⚙️ PHYSIK-FORMELN MIT SPIELER-ATTRIBUTEN

**Ball-Spieler Momentum-Transfer (neu):**
```
normal = (ball.pos - player.pos).normalized()
player_mass_factor = 1.0 / player.mass  # Leichtere Spieler = mehr Effekt
player_hardness = player.hardness       # Elastizität des Spielers

# Spieler-Impuls mit Attribute
player_impact = player.velocity * player_mass_factor
if player.is_boosting:
    player_impact *= (player.boost_force / player.arrow_speed)

# Ball-Geschwindigkeit mit Spieler-Attribute
momentum = player_impact * player.mass * (0.5 * player_hardness)
ball.velocity += momentum
ball.velocity = ball.velocity.reflect(normal)

# Spieler-Reibung (Deceleration)
player.velocity *= player.friction

if ball.velocity.length() > MAX_SPEED:
    ball.velocity = ball.velocity.normalized() * MAX_SPEED
```

**Spieler-Beschleunigung (neu):**
```
# Statt: velocity = input * MOVE_SPEED
# Neu: Graduelles Beschleunigen mit Spieler-Attribute

acceleration = player.acceleration
current_max_speed = player.arrow_speed
target_velocity = input_direction * current_max_speed

# Smooth acceleration über delta
velocity = velocity.lerp(target_velocity, acceleration * delta / 1000.0)
```

**Spieler-Rotation (bleibt gleich):**
```
# Always look at ball - instant rotation at 60 FPS feels smooth
player.rotation = atan2(ball.y - player.y, ball.x - player.x)
```

---

### 🎮 GAMEPLAY-MECHANIKEN (UPDATED)

**Initial Setup:**
```
Zentraler Raum:
  - 1 Spieler Team 1 (oben, in Raum)
  - 1 Spieler Team 2 (rechts, in Raum)
  - 1 Spieler Team 3 (links, in Raum)
  - Ball im Center

Oben-Raum:
  - 1 Spieler Team 1 (Verteidiger des oberen Tors)

Rechts-Raum:
  - 1 Spieler Team 2 (Verteidiger des rechten Tors)

Links-Raum:
  - 1 Spieler Team 3 (Verteidiger des linken Tors)

Unten-Raum:
  - 2 Teams konkurrieren (kein Verteidiger-Team)
  - Team 1 & 2 können hier ein Tor schießen
  - Team 3 können hier nicht schießen

Reserve-Spieler:
  - Werden später hinzugefügt (Phase 2)
  - Können mit Buttons oder automatisch gewechselt werden
```

**Kontrollen (UNCHANGED):**
- Pfeiltasten: Bewegung (Geschwindigkeit = player.arrow_speed)
- Space/Feuer: Boost (Impuls in Richtung Ball)
- Rotation: Automatisch zum Ball

---

### 📊 NEUE SPIELER-KLASSE STRUKTUR

```gdscript
class_name Player extends CharacterBody2D

# Physik-Attribute
var attributes: PlayerAttributes

# Position & Bewegung
var position: Vector2
var velocity: Vector2 = Vector2.ZERO
var rotation: float = 0.0
var radius: float = 10.0

# Eingabe
var input_vector: Vector2 = Vector2.ZERO
var is_boosting: bool = false

# Raum-Zugehörigkeit
var current_room: String = "center"
var team_id: int                 # 1, 2, 3
var player_number: int           # 1-8 pro Team
var is_active: bool = true       # Aktiv oder auf der Bank

# Physik-Verhalten (player-spezifisch)
var current_speed: float = 0.0
var boost_force: float = 1000.0

# Methoden
func _ready() -> void
func _process(delta: float) -> void

func update_input(delta: float, input_vector: Vector2, is_boosting: bool) -> void
    # input_vector bereits vom InputManager erhalten
    self.input_vector = input_vector
    self.is_boosting = is_boosting

func update_physics(delta: float) -> void
    # 1. Beschleunigung mit player.acceleration
    var target_velocity = input_vector * attributes.arrow_speed
    velocity = velocity.lerp(target_velocity, attributes.acceleration * delta / 1000.0)
    
    # 2. Reibung anwenden
    if input_vector.length() == 0:
        velocity *= attributes.friction
    
    # 3. Position aktualisieren
    position += velocity * delta
    
    # 4. Zum Ball drehen
    rotate_to_ball()
    
    # 5. Raum-Grenzen einhalten
    clamp_to_room()

func apply_collision_response(ball: Ball) -> void
    # Mit Spieler-Attributen (siehe Physics-Formeln oben)
    
func get_mass() -> float:
    return attributes.mass
    
func get_hardness() -> float:
    return attributes.hardness
```

---

### 🎯 IMPLEMENTATION PRIORITIES (DAY 1-5)

**DAY 1: RoomManager (unchanged)**
- Load 5 Räume
- Walls & Goals
- Door-Zonen

**DAY 2A: PlayerManager (UPDATED)**
- Load PlayerAttributes System
- Spawn 5 aktive Spieler (1 pro Raum + 1 extra in Center)
- Input-Handling für Attribute-Spieler
- Momentum-Transfer mit Attribute berechnen

**DAY 2B: Ball System (UPDATED)**
- Größe: Radius = 5px (halb so groß wie Spieler)
- Physik: Reibung, Elastizität (unchanged)
- Kollisionen mit Attribute-Spielern
- Momentum-Berechnung mit player.mass & player.hardness

**DAY 3: CameraController (unchanged)**
- Smooth Follow
- Room Clamping

**DAY 4-5: Integration & Attribute-Tuning**
- Teste verschiedene Spieler-Attribute
- Balance für Gameplay
- Raum-Übergänge
- Performance auf 60 FPS

---

### 📋 UPDATED SUCCESS CRITERIA

After Phase 1 (with new requirements):

- ✅ 5 Räume laden korrekt
- ✅ 5 aktive Spieler spawnen (1 pro Raum + 1 extra)
- ✅ Spieler-Attribute werden geladen
- ✅ Pfeiltasten steuern Spieler (mit arrow_speed Attribute)
- ✅ Space-Taste boostet mit Momentum-Transfer
- ✅ **Ball-Größe: Hälfte von Spieler (5px vs 10px)**
- ✅ **Spieler-Attribute beeinflussen Physik**
  - Leichtere Spieler = mehr Ballimpuls
  - Größere Reibung = bessere Kontrolle
  - Höhere Elastizität = bessere Prallwirkung
- ✅ Spieler-Ball-Kollision mit Attributen
- ✅ Mauern prallen Spieler-Attribute ab
- ✅ Tore werden erkannt
- ✅ Kamera folgt sanft
- ✅ Raum-Übergänge funktionieren
- ✅ **60 FPS mit 5 Spielern**
- ✅ Keine Physics-Fehler oder Clipping

---

### 🔧 KRITISCHE KONSTANTEN (UPDATED)

```gdscript
# Dimensionen
const PLAYER_RADIUS: float = 10.0        # 20px Durchmesser
const BALL_RADIUS: float = 5.0           # 10px (halb so groß)
const ROOM_SIZE: Vector2 = Vector2(800, 600)

# Spieler (Basis-Werte, können pro Spieler variieren)
const DEFAULT_ARROW_SPEED: float = 400.0
const DEFAULT_ACCELERATION: float = 400.0
const DEFAULT_FRICTION: float = 0.95
const DEFAULT_MASS: float = 1.0
const DEFAULT_HARDNESS: float = 0.85
const BOOST_FORCE: float = 1000.0

# Ball
const BALL_FRICTION: float = 0.98
const BALL_ELASTICITY: float = 0.85
const MAX_SPEED: float = 600.0

# Kamera
const LERP_FACTOR: float = 0.1
const ROOM_MARGIN: Vector2 = Vector2(400, 300)

# Physik
const MOMENTUM_TRANSFER: float = 0.5
const SEPARATION_MARGIN: float = 5
```

---

**Bereit für BMAD-Implementierung mit aktualisierten Specs! 🚀**
