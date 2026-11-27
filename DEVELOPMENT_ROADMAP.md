# 🛣️ Projectyle - Entwicklungsfahrplan (Roadmap)

## 📅 Phasen-Übersicht

Das Projekt wird in **5 Phasen** unterteilt, die von grundlegenden Systemen zu vollständigem Gameplay führen.

---

## 🔧 PHASE 1: Foundation & Core Systems (Woche 1)

**Ziel**: Grundlegende Game-Systeme aufbauen

### 1.1 Raumverwaltungs-System
- [ ] Raum-Datenstruktur definieren (5 Räume als Objekte)
- [ ] Raum-Layout erstellen (Kreuz-Anordnung)
- [ ] Raum-Übergänge definieren (welche Räume verbunden sind)
- [ ] Raum-Rendering-System (welche Raum wird gezeichnet)
- [ ] Raum-Größe standardisieren (~800x800 Pixel pro Raum)

**Deliverables**:
- `RoomManager.gd` - Verwaltet alle 5 Räume
- `Room.gd` - Raum-Klasse mit Eigenschaften
- `room_data.json` - Raum-Konfiguration

**Testkriterium**: Alle 5 Räume können geladen und angezeigt werden

---

### 1.2 Spieler-System
- [ ] Spieler-Klasse erstellen (`Player.gd`)
- [ ] Bewegungssystem (Pfeiltasten → Bewegung)
- [ ] Rotation zum Ball (Auto-Facing)
- [ ] Stoß/Impuls-System (Space → Beschleunigung zum Ball)
- [ ] Spieler-Rendering (3 unterschiedliche Farben)

**Deliverables**:
- `Player.gd` - Spieler-Logik
- `PlayerController.gd` - Input-Handling
- `player_manager.gd` - Verwaltet 3 Spieler

**Testkriterium**: Ein Spieler kann sich bewegen und zum Ball drehen

---

### 1.3 Ball-Physics-System
- [ ] Ball-Klasse erstellen (`Ball.gd`)
- [ ] Physik-Engine (Gravity, Reibung, Elastizität)
- [ ] Wandkollisionen (Abprall an Raum-Grenzen)
- [ ] Spieler-Kollisionen (Ball wird gestoßen)
- [ ] Ball-Tracking für Kamera

**Deliverables**:
- `Ball.gd` - Ball-Logik
- `PhysicsConfig.gd` - Physics-Konstanten
- Physics-Tests mit Print-Ausgaben

**Testkriterium**: Ball fällt nicht ab, rollt realistische, prallt an Wänden ab

---

### 1.4 Kamera-System
- [ ] Camera2D einrichten
- [ ] Soft-Follow zum Ball
- [ ] Raum-Grenzen respektieren
- [ ] Zoom auf Raum-Größe

**Deliverables**:
- `CameraController.gd` - Kamera-Logik
- Smooth-Follow Implementierung

**Testkriterium**: Kamera folgt Ball weich, bleibt im Raum

---

## 🎮 PHASE 2: Gameplay Mechanics (Woche 2)

**Ziel**: Spielmechaniken funktionstüchtig machen

### 2.1 Tor-System
- [ ] Tor-Erkennungssystem
- [ ] Tor-Zonen definieren (oben, rechts, links, unten-links, unten-rechts)
- [ ] Ball-in-Tor-Erkennung
- [ ] Scoring-System
- [ ] Ball-Reset nach Tor

**Deliverables**:
- `GoalDetector.gd` - Tor-Erkennung
- `ScoringSystem.gd` - Score verwalten
- `Goal.gd` - Tor-Zone-Klasse

**Testkriterium**: Tor wird erkannt, Score wird aktualisiert

---

### 2.2 Raum-Übergänge
- [ ] Ball bewegt sich zwischen Räumen
- [ ] Türen/Übergänge definieren (4 Öffnungen pro Raum)
- [ ] Automatischer Raum-Wechsel bei Ball-Bewegung
- [ ] Spieler-Raum-Tracking

**Deliverables**:
- `RoomTransition.gd` - Raum-Wechsel-Logik
- `Door.gd` - Tür/Öffnungs-System

**Testkriterium**: Ball kann zwischen Räumen bewegt werden

---

### 2.3 Multi-Player-Synchronisation
- [ ] 3 Spieler gleichzeitig in einem Raum
- [ ] Input-Handling für 3 Spieler
- [ ] Spieler-Position-Management
- [ ] Unterschiedliche Steuerungen pro Spieler

**Deliverables**:
- Multi-Player Input System
- Spieler-ID System (Spieler 1, 2, 3)

**Testkriterium**: 3 Spieler können gleichzeitig spielen

---

### 2.4 HUD & UI
- [ ] Score-Anzeige (3 Spieler-Scores)
- [ ] Game-State-Anzeige
- [ ] Countdown-Timer
- [ ] Pause-Screen
- [ ] Tor-Animation ("GOAL!")

**Deliverables**:
- `HUD.gd` - Head-Up-Display
- `UIManager.gd` - UI-Verwaltung
- Szenen für Pause, GameOver

**Testkriterium**: Score wird angezeigt und aktualisiert

---

## 🎨 PHASE 3: Polish & Effects (Woche 3)

**Ziel**: Visuelle und Audio-Effekte hinzufügen

### 3.1 Grafiken & Animationen
- [ ] Spieler-Sprites (3 Farben)
- [ ] Ball-Sprite
- [ ] Raum-Hintergründe
- [ ] Tor-Markierungen
- [ ] Wand-Texturen

**Deliverables**:
- Sprite-Assets (PNG-Dateien)
- Animations-Controller

**Testkriterium**: Spielfeld sieht ansprechend aus

---

### 3.2 Sound & Musik
- [ ] Ball-Treffer-Sound
- [ ] Tor-Sound
- [ ] Countdown-Sound
- [ ] Hintergrund-Musik
- [ ] Pause-Sound

**Deliverables**:
- Audio-Dateien (WAV/OGG)
- `AudioManager.gd` - Sound-Wiedergabe

**Testkriterium**: Sounds spielen zur richtigen Zeit ab

---

### 3.3 Effekte & Feedback
- [ ] Partikel-Effekte bei Ball-Treffer
- [ ] Bildschirm-Shake bei Tor
- [ ] Farbige Blitze bei Erfolg
- [ ] Trail/Pfad des Balls (optional)

**Deliverables**:
- Partikel-Systeme
- `EffectManager.gd`

**Testkriterium**: Effekte verbessern Spielgefühl

---

## 🎯 PHASE 4: Game States & Flow (Woche 4)

**Ziel**: Komplette Spielfluss-Logik

### 4.1 Game State Machine
- [ ] Zustände definieren (Menu, Countdown, Playing, Paused, GoalScored, GameOver)
- [ ] State-Übergänge
- [ ] State-basierte Logik

**Deliverables**:
- `GameStateManager.gd` - State-Machine
- `GameState.gd` - Base-Klasse

**Testkriterium**: Spielzustände funktionieren korrekt

---

### 4.2 Menü-System
- [ ] Hauptmenü
- [ ] Spielstart-Optionen
- [ ] Einstellungen (Schwierigkeit, etc.)
- [ ] Spielerauswahl
- [ ] Game-Over-Screen

**Deliverables**:
- Menü-Szenen (`.tscn`)
- `MenuController.gd`

**Testkriterium**: Navigieren durch Menü funktioniert

---

### 4.3 Pause & Resume
- [ ] Pause-Button (ESC)
- [ ] Pause-Screen
- [ ] Resume-Logik
- [ ] Optionen im Pause-Menu

**Deliverables**:
- Pause-Screen-Szene
- Pause-Handler in Main-Loop

**Testkriterium**: Spiel kann pausiert und fortgesetzt werden

---

### 4.4 Schwierigkeitsgrade
- [ ] Easy Mode (langsamer Ball, größere Spieler)
- [ ] Normal Mode (Standard)
- [ ] Hard Mode (schneller Ball, kleinere Spieler)
- [ ] Dynamische Parameter-Anpassung

**Deliverables**:
- `DifficultyManager.gd`
- Difficulty-Presets

**Testkriterium**: Schwierigkeitsgrade verändern Spielweise

---

## 🚀 PHASE 5: Optimization & Polish (Woche 5)

**Ziel**: Performance, Balance, Feintuning

### 5.1 Performance-Optimization
- [ ] Physics-Performance überprüfen
- [ ] Rendering-Optimierungen
- [ ] Memory-Leaks beheben
- [ ] FPS-Profiling und Fixes

**Deliverables**:
- Performance-Report
- Optimierte Scripts

**Testkriterium**: Stabile 60 FPS

---

### 5.2 Gameplay-Balancing
- [ ] Ball-Geschwindigkeit testen
- [ ] Spieler-Größe/Hitbox anpassen
- [ ] Tor-Größe optimieren
- [ ] Schwierigkeit skalieren

**Deliverables**:
- Balance-Report
- Angepasste Konstanten

**Testkriterium**: Gameplay fühlt sich fair an

---

### 5.3 Bug-Fixes & Testing
- [ ] Systematische Tests durchführen
- [ ] Edge-Cases testen
- [ ] Bug-Fixes durchführen
- [ ] Cross-Browser/Platform-Testing (wenn nötig)

**Deliverables**:
- Bug-Report
- Test-Cases

**Testkriterium**: Keine kritischen Bugs

---

### 5.4 Export & Distribution
- [ ] Für Windows exportieren
- [ ] Für Linux/Mac exportieren (optional)
- [ ] für Web exportieren (optional)
- [ ] Finale Dokumentation

**Deliverables**:
- Exportierte Game-Dateien
- Release-Notes

**Testkriterium**: Spiel läuft auf Zielplattformen

---

## 📊 Zeitplan & Meilensteine

| Phase | Woche | Focus | Meilenstein |
|-------|-------|-------|-------------|
| **1** | Woche 1 | Foundation | ✅ Core Systems funktionieren |
| **2** | Woche 2 | Mechanics | ✅ Spielbar mit 3 Spielern |
| **3** | Woche 3 | Polish | ✅ Visuell ansprechend |
| **4** | Woche 4 | Flow | ✅ Komplettes Spiel playbar |
| **5** | Woche 5 | Optimization | ✅ Release-Ready |

---

## 🎯 Priorität nach Phasen

### MVP (Minimum Viable Product) - Ende Phase 2
- ✅ 3 Spieler spielbar
- ✅ Ball-Physik funktioniert
- ✅ Scoring funktioniert
- ✅ Raum-Übergänge
- ✅ Basic UI

### Alpha - Ende Phase 3
- ✅ Grafiken & Sounds
- ✅ Visuelle Effekte
- ✅ Polish verbessert

### Beta - Ende Phase 4
- ✅ Kompletter Spielfluss
- ✅ Alle Menüs
- ✅ Alle Game-States

### Release - Ende Phase 5
- ✅ Optimiert
- ✅ Balanciert
- ✅ Fehlerfrei

---

## 🛠️ Entwicklungs-Tools & Workflow

### Verwendete Tools
- **Godot 4.7.2** - Game Engine
- **GDScript** - Programmiersprache
- **Git** - Version Control
- **BMAD Agents** - AI-Assisted Development

### Workflow
1. **Plan**: Schreibe Anforderungen (Specification)
2. **Design**: Verwende @bmad-agent-architect für Design
3. **Implement**: Verwende @bmad-agent-dev für Coding
4. **Review**: Verwende @bmad-code-review für Quality
5. **Test**: Verwende @bmad-qa für Test-Erstellung
6. **Iterate**: Verbesserungen basierend auf Feedback

### BMAD Agent Usage pro Phase

| Phase | Agents | Aufgabe |
|-------|--------|---------|
| 1 | Architect | System-Design |
| 1-2 | Dev | Code-Implementierung |
| 2-5 | Code Review | Quality-Checks |
| 3-4 | QA | Test-Generierung |
| 4 | PM | Timeline-Management |
| 5 | Dev | Optimierung |

---

## 📁 Datei-Struktur für Implementierung

```
Projectyle/
├── scenes/
│   ├── main.tscn              # Hauptszene
│   ├── rooms/
│   │   ├── room_manager.tscn  # Raum-Manager
│   │   ├── room.tscn          # Template-Raum
│   │   └── room_data.json     # Raum-Konfiguration
│   ├── players/
│   │   ├── player.tscn        # Spieler-Prefab
│   │   └── player_manager.tscn
│   ├── ball/
│   │   └── ball.tscn          # Ball-Objekt
│   ├── ui/
│   │   ├── hud.tscn           # Haupt-HUD
│   │   ├── menu.tscn          # Hauptmenü
│   │   ├── pause_screen.tscn  # Pause-Screen
│   │   └── game_over.tscn     # Game-Over-Screen
│   └── effects/
│       ├── goal_effect.tscn   # Tor-Effekt
│       └── particles/         # Partikel-Systeme
│
├── scripts/
│   ├── core/
│   │   ├── game_manager.gd    # Hauptkontroller
│   │   ├── game_state_manager.gd
│   │   └── room_manager.gd
│   ├── player/
│   │   ├── player.gd          # Spieler-Logik
│   │   └── player_controller.gd
│   ├── ball/
│   │   ├── ball.gd            # Ball-Logik
│   │   ├── ball_physics.gd    # Physics-Engine
│   │   └── goal_detector.gd   # Tor-Erkennung
│   ├── ui/
│   │   ├── hud.gd
│   │   ├── menu_controller.gd
│   │   └── ui_manager.gd
│   ├── managers/
│   │   ├── scoring_system.gd
│   │   ├── audio_manager.gd
│   │   ├── effect_manager.gd
│   │   └── difficulty_manager.gd
│   └── utils/
│       ├── physics_config.gd  # Konstanten
│       └── room_data.json     # Daten
│
├── assets/
│   ├── sprites/
│   │   ├── players/           # Spieler-Sprites
│   │   ├── ball/              # Ball-Sprites
│   │   ├── rooms/             # Raum-Hintergründe
│   │   └── ui/                # UI-Icons
│   ├── sounds/
│   │   ├── effects/           # Sound-Effekte
│   │   └── music/             # Musik-Tracks
│   └── fonts/
│       └── game_font.ttf      # Spiel-Font
│
└── docs/
    ├── GAMEPLAY_SPECIFICATION.md
    ├── DEVELOPMENT_ROADMAP.md (this file)
    └── ARCHITECTURE.md
```

---

## 🚦 Nächste Schritte (Sofort)

1. ✅ Lesen Sie diese Roadmap komplett
2. ⏭️ Verwenden Sie @bmad-agent-architect für detailliertes Design
3. ⏭️ Erstellen Sie Klasse-Diagramme für Spieler, Ball, Raum
4. ⏭️ Definieren Sie Datenkontrakten zwischen Systemen
5. ⏭️ Starten Sie mit Phase 1: Foundation

---

## 📞 Fragen? Verwendung von BMAD Agents

```bash
# Für Architektur-Fragen:
@bmad-agent-architect "Design the room transition system"

# Für Implementierung:
@bmad-agent-dev "Create the Player.gd script with movement"

# Für Code-Review:
@bmad-code-review "Review my ball physics implementation"

# Für Tests:
@bmad-qa "Create E2E tests for the scoring system"

# Für Projekt-Management:
@bmad-agent-pm "Create sprint plan for Phase 1"
```

---

**Version**: 1.0  
**Datum**: 27.11.2026  
**Status**: Ready for Phase 1 Implementation  
**Next**: Starten Sie mit Raumverwaltungs-System (Phase 1.1)
