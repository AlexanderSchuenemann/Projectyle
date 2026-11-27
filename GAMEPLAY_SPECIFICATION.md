# 🎮 Projectyle - Detaillierte Spielspezifikation

## 📋 Spielübersicht

**Projectyle** ist ein 3-Spieler Air Hockey Spiel mit 5 Räumen, die als Kreuz angeordnet sind. Das Ziel ist, den Ball in die gegnerischen Torräume zu schießen und dabei die eigenen Tore zu verteidigen.

---

## 🎯 Spielmechaniken

### Spieleranzahl
- **3 Spieler** in einem Spiel
- **3 Teams** (einer pro Spieler)
- Jedes Team hat einen **eigenen Torraum zur Verteidigung** und greift zwei gegnerische Torräume an

### Raumstruktur (Kreuz-Layout)

```
                    [OBEN]
                   (1 Tor oben)
                      |
                      |
    [LINKS]---[MITTE]---[RECHTS]
   (1 Tor)   (4 Tore)  (1 Tor)
                      |
                      |
                    [UNTEN]
                (2 Tore: links/rechts)
```

#### Mittlerer Raum (Startbereich)
- **Tore**: 4 Stück (oben, rechts, unten, links)
- **Größe**: Volles Spielfeld beim Start
- **Funktion**: Hauptspielbereich, Ballstart-Position
- **Spieler-Positionen beim Anstoss**:
  - Spieler 1 (Oben): Position oben, verteidigt oben-Tor
  - Spieler 2 (Rechts): Position rechts, verteidigt rechts-Tor
  - Spieler 3 (Unten/Links): Position links-unten, verteidigt links-Tor

#### Oberer Raum
- **Tore**: 1 Tor (oben)
- **Ausgang**: 1 Öffnung zurück zur Mitte (unten)
- **Funktion**: Angriffsraum für Spieler 2+3 auf Spieler 1
- **Größe**: Gleich mittlerer Raum

#### Rechter Raum
- **Tore**: 1 Tor (rechts)
- **Ausgang**: 1 Öffnung zurück zur Mitte (links)
- **Funktion**: Angriffsraum für Spieler 1+3 auf Spieler 2
- **Größe**: Gleich mittlerer Raum

#### Linker Raum
- **Tore**: 1 Tor (links)
- **Ausgang**: 1 Öffnung zurück zur Mitte (rechts)
- **Funktion**: Angriffsraum für Spieler 1+2 auf Spieler 3
- **Größe**: Gleich mittlerer Raum

#### Unterer Raum
- **Tore**: 2 Tore (unten-links und unten-rechts)
- **Ausgang**: 1 Öffnung zurück zur Mitte (oben)
- **Funktion**: Übergangsbreich, beide Tore können von Spieler 1 und 2 angegriffen werden
- **Größe**: Gleich mittlerer Raum

### Torräume (Verteidigungsbereiche)

Jeder Spieler hat einen **Torraum**, den er verteidigen muss:

| Spieler | Verteidigt | Position | Torraum-Eingang |
|---------|-----------|----------|-----------------|
| Spieler 1 | Oben-Tor | Oben | Oben-Raum |
| Spieler 2 | Rechts-Tor | Rechts | Rechts-Raum |
| Spieler 3 | Links-Tor | Links | Links-Raum |

**Torraum-Regeln:**
- Gegnerische Spieler können ein Tor erzielen, indem sie den Ball in den Torraum schießen
- Der Defender muss versuchen, den Ball zu blocken
- Beim Tor: Ball zurück zur Mitte, Score wird aktualisiert

---

## 🎮 Spielersteuerung

### Bewegung
- **Pfeiltasten** (↑ ↓ ← →) bewegen den Spieler
- **Der Spieler zeigt immer zum Ball** (Auto-Rotation zur Ball-Position)
- **Bewegungstyp**: Smooth, kontinuierlich
- **Spieler-Größe**: Kleine Pucks/Paddel
- **Spieler-Geschwindigkeit**: ~400 Pixel/Sekunde

### Action
- **Spacebar / Feuer**: 
  - Spieler beschleunigt auf den Ball zu
  - Erzeugt einen Impuls in Richtung Ball
  - Wirkt wie ein "Air Hockey Stoß"
  - Kurzfristige Geschwindigkeitssteigerung

### Steuerungslogik
```
1. Spieler bewegt sich mit Pfeiltasten
2. Spieler dreht sich automatisch zum Ball
3. Bei Spacebar: Impuls in Richtung Ball
4. Wenn Spieler den Ball trifft: Ball erhält Geschwindigkeit
```

---

## ⚽ Ball-Physik

### Ball-Eigenschaften
- **Größe**: Klein (Radius ~8-10 Pixel)
- **Masse**: Leicht, aber tragbar
- **Startposition**: Mitte des mittleren Raums
- **Startgeschwindigkeit**: 0 (ruhend)

### Physics-Engine
- **Gravity**: Minimal oder keine (Tabletop-View)
- **Reibung**: Moderate Reibung zum Verlangsamen
- **Elastizität**: Hohe Elastizität beim Abprall an Wänden
- **Maximalgeschwindigkeit**: ~600 Pixel/Sekunde

### Ball-Verhalten
1. **Normale Bewegung**: Kontinuierliche Bewegung mit Reibung
2. **Wandkollision**: Abprall mit Elastizität
3. **Spieler-Kollision**: Abstoß in Bewegungsrichtung des Spielers
4. **Tor-Erkennung**: Prüfung beim Betreten eines Torraums

---

## 📸 Kamera-System

### Kamera-Verhalten
- **Folgt dem Ball**: Soft-Follow (nicht hart, sondern weich/smooth)
- **Zoom**: Fest auf 1 Raum-Größe
- **Perspektive**: Top-Down (von oben herabschauend)
- **Bildschirm-Größe**: Kleiner als 1 Raum
  - Spieler können Ball folgen, aber nicht überall sehen
  - Strategie: Ball-Tracking wird wichtig

### Kamera-Mathematik
```gdscript
# Soft-Follow zur Ball-Position
camera_pos = lerp(camera_pos, ball_pos, 0.1)
# 0.1 = Softness-Faktor (10% pro Frame-Follow)
```

---

## 🏆 Scoring-System

### Tor-Erkennung
- Wenn Ball in Torraum eindringt → **Tor gezählt**
- Scorer: Der Spieler, der den Ball zuletzt gestoßen hat
- Defender: Der Spieler des angegriffenen Teams

### Score-Zählung
- **Pro Tor**: +1 Punkt für Angreifer
- **Pro Block/Rettung**: Optional, zählt aktuell nicht
- **Spielende**: Z.B. Erst zu 5 Toren oder Zeit-Limit

### Score-Anzeige (HUD)
```
Player 1 (Oben):  5 Punkte
Player 2 (Rechts): 3 Punkte
Player 3 (Links):  7 Punkte
```

---

## 🎲 Spielzustände

### Game States
1. **Menu** - Hauptmenü, Spielstart
2. **CountDown** - Countdown vor Match-Start (3...2...1...)
3. **Playing** - Aktives Gameplay
4. **Paused** - Pause mit ESC
5. **GoalScored** - Tor-Animation, kurze Pause vor Reset
6. **GameOver** - Spielende, Siegeranzeige
7. **Menu** - Zurück zum Menü

---

## 🔄 Spielfluss

### Round-Ablauf

```
1. SPIELSTART (Mitte)
   └─ Ball in Mitte, Spieler an Positionen
   └─ Countdown: 3...2...1...GO!

2. GAMEPLAY
   └─ Spieler bewegen sich mit Pfeiltasten
   └─ Spieler stoßen Ball mit Space
   └─ Ball folgt Physik-Regeln
   └─ Kamera folgt dem Ball (soft)

3. BALL VERLÄSST RAUM
   └─ Ball bewegt sich in angrenzenden Raum
   └─ Kamera-Schwenk zu neuem Raum
   └─ Gameplay setzt sich fort

4. TOR ERZIELT
   └─ Ball trifft Torraum
   └─ Tor-Sound + Animation
   └─ Score wird aktualisiert
   └─ Brief Pause (1-2 Sekunden)
   └─ Ball-Reset zur Mitte
   └─ Gameplay setzt sich fort

5. SPIELENDE
   └─ Erreicht Score-Limit (z.B. 10 Tore)
   └─ Sieger wird angezeigt
   └─ Rückkehr zum Menü
```

---

## 🎨 Visuelle Elemente

### Essential Graphics
- **Spielfeld**: Grid-Layout der 5 Räume
- **Ball**: Kleine Kugel/Puck
- **Spieler**: 3 unterschiedliche Farben (Rot, Blau, Grün)
- **Paddle**: Kleine Stöcke/Pucks pro Spieler
- **Tore**: Zonen, die als Tor-Markierungen angezeigt werden
- **Wände**: Grenzen zwischen Räumen

### HUD-Elemente
- **Score**: Oben links/rechts Spieler-Scores
- **Ball-Position**: Optional, Radar oder Mini-Map
- **Countdown**: Beim Match-Start
- **Tor-Animation**: "GOAL!" Text mit Sound
- **Pause-Screen**: ESC zum Pausieren

---

## ⌨️ Vollständige Steuerung

| Taste | Aktion | Effekt |
|-------|--------|--------|
| **↑** | Nach Oben | Spieler bewegt sich nach oben |
| **↓** | Nach Unten | Spieler bewegt sich nach unten |
| **←** | Nach Links | Spieler bewegt sich nach links |
| **→** | Nach Rechts | Spieler bewegt sich nach rechts |
| **SPACE** | Stoß/Feuer | Spieler beschleunigt zum Ball |
| **ESC** | Pause | Spiel pausieren/fortsetzen |
| **R** | Restart | Level neu starten |
| **M** | Menü | Zurück zum Menü |

---

## 🔊 Audio & Effects

### Sound-Effekte
- **Ball trifft Spieler**: Klack-Sound
- **Ball trifft Wand**: Pong-ähnlicher Sound
- **Tor erzielt**: Triumphierend/Erfolgs-Sound
- **Countdown**: Tick-Tick-Tick
- **Spiel-Musik**: Hintergrund-Loop

### Musik
- **Menu-Music**: Entspannt
- **Game-Music**: Dynamisch, Tempo-anpassbar
- **Goal-Jingle**: Kurzes triumphales Lied

---

## 📊 Difficulty/Balancing

### Level 1 (Einfach)
- Langsamere Ball-Geschwindigkeit
- Größere Spieler
- Weniger Reibung (Ball gleitet mehr)

### Level 2 (Mittel)
- Standard-Einstellungen (wie oben beschrieben)
- Ausgewogene Geschwindigkeiten

### Level 3 (Schwer)
- Schnellerer Ball
- Kleinere Spieler
- Höhere Reibung (schnellere Verlangsamung)

---

## 🎯 Nächste Schritte (Entwicklungs-Roadmap)

Siehe: `DEVELOPMENT_ROADMAP.md`

---

## 📚 Referenzen

**Original Projectyle (Amiga)**
- Video: Air Hockey Gameplay
- 3-Spieler Modus
- Arcade-Action
- Simple aber herausfordernd

**Godot 4.7.2 Engine**
- Physics2D für Ball-Mechaniken
- CharacterBody2D für Spieler
- Camera2D mit Smooth-Follow
- Input-System für Steuerung

---

**Version**: 1.0  
**Datum**: 27.11.2026  
**Status**: Spezifikation abgeschlossen - Ready for Architecture Design
