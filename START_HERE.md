# 🚀 START HERE - Projectyle Development Guide

**Projectyle** is a 3-Player Air Hockey arcade game remake for Godot 4.7.2. This guide helps you get started.

---

## 📋 Five-Minute Overview

**What is Projectyle?**
- 3-player air hockey game (like Pong, but with 3 teams)
- 5 interconnected rooms arranged in a cross pattern
- Players compete to score goals in opponent zones
- Physics-based ball system with top-down camera

**How to Play:**
- **Controls**: Arrow Keys (move) + Space (boost/accelerate to ball)
- **Goal**: Score 10 goals before opponents
- **Win**: First team to 10 points wins

**Game Layout:**
```
         [TOP ROOM]
              │
[LEFT]─[CENTER]─[RIGHT]
              │
       [BOTTOM ROOM]
```

---

## 🎓 Getting Started (Choose Your Path)

### Path 1️⃣: I'm New to Projectyle
**Time**: 30 minutes

1. ✅ Read this file (5 min) - You're reading it now!
2. ✅ Read [GAMEPLAY_SPECIFICATION.md](GAMEPLAY_SPECIFICATION.md) (10 min) - Understand all game mechanics
3. ✅ Read [SYSTEM_ARCHITECTURE.md](SYSTEM_ARCHITECTURE.md) (15 min) - Understand technical design

**After this**: You'll understand what we're building and how it works!

---

### Path 2️⃣: I'm Implementing Phase 1
**Time**: 90 minutes

1. ✅ Read [GAMEPLAY_SPECIFICATION.md](GAMEPLAY_SPECIFICATION.md) (10 min)
2. ✅ Read [SYSTEM_ARCHITECTURE.md](SYSTEM_ARCHITECTURE.md) (20 min)
3. ✅ Read [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md) (30 min) - Focus on Phase 1
4. ✅ Start implementing following Phase 1.1-1.4 tasks

**What you'll build in Phase 1:**
- RoomManager.gd (5-room management)
- Player.gd (player controls + ball rotation)
- Ball.gd (physics + room transitions)
- CameraController.gd (soft-follow camera)

---

### Path 3️⃣: I Want to Use BMAD Agents
**Time**: 20 minutes

1. ✅ Read [BMAD_AGENTS_GUIDE.md](BMAD_AGENTS_GUIDE.md) (20 min)

**After this**: You can use AI agents for design, coding, testing, and reviews!

**Quick Example:**
```
@bmad-agent-architect "Design the 5-room cross-shaped arena with 3-player physics"
```

---

### Path 4️⃣: I'm Reviewing the Design
**Time**: 60 minutes

1. ✅ Read [SYSTEM_ARCHITECTURE.md](SYSTEM_ARCHITECTURE.md) (20 min)
2. ✅ Read [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md) (30 min)
3. ✅ Provide feedback on design or suggest changes

---

## 🎯 Key Concepts to Understand

### 1. The 5-Room Layout
```
Single room = 800x600 pixels
Rooms connect at doorways
Central room has 4 goals (one per direction)
Side rooms have 1 goal each
Bottom room has 2 goals
```

### 2. The 3 Players & Teams
```
Player 1 (Top)    → Defends TOP goal
Player 2 (Right)  → Defends RIGHT goal
Player 3 (Left)   → Defends LEFT goal
```

Each player controls their puck with arrow keys + space.

### 3. Ball Physics
```
- Friction: Slows down over time (0.98x per frame)
- Elasticity: Bounces off walls (0.85x energy)
- Max Speed: 600 pixels/second
- Moves between rooms automatically
```

### 4. Scoring
```
- Ball enters opponent's goal = +1 point for attacker
- First to 10 wins (configurable)
- Ball resets to center after goal
```

---

## 🛠️ Technical Stack

| Component | Technology | Details |
|-----------|-----------|---------|
| **Engine** | Godot 4.7.2 | Open-source game engine |
| **Language** | GDScript | Python-like scripting language |
| **Physics** | Physics2D | Built-in 2D physics engine |
| **Platform** | Windows/Linux/Mac | Multi-platform export |
| **Target FPS** | 60 FPS | Smooth arcade gameplay |

---

## 📁 Project Structure

```
Projectyle/
├── 📄 GAMEPLAY_SPECIFICATION.md   ← Game rules & mechanics
├── 📄 SYSTEM_ARCHITECTURE.md      ← Technical design
├── 📄 DEVELOPMENT_ROADMAP.md      ← Phase 1-5 tasks
├── 📄 BMAD_AGENTS_GUIDE.md        ← AI agent usage
├── 🎬 scenes/                     ← Godot scene files
├── 📝 scripts/                    ← GDScript code
│   ├── core/                      ← Manager systems
│   ├── player/                    ← Player logic
│   ├── ball/                      ← Ball physics
│   ├── ui/                        ← Menus & HUD
│   └── managers/                  ← Audio, effects, etc.
├── 🎨 assets/                     ← Sprites, sounds
└── ⚙️ project.godot               ← Godot config
```

---

## 🎮 Development Phases

### Phase 1 (Week 1) - Foundation
✅ **Status**: Design Complete → Ready to Start

**What you'll build:**
- Room management system
- 3-player control system
- Ball physics engine
- Camera system

**Deliverables**: Game is playable with 3 players, basic physics works

---

### Phase 2 (Week 2) - Gameplay
⏳ **Status**: Planning

**What you'll build:**
- Goal detection
- Scoring system
- Room transitions
- 3-player synchronization
- HUD display

**Deliverables**: Fully playable game with scoring

---

### Phases 3-5
⏳ **Status**: Planning

- Phase 3: Graphics, sounds, effects
- Phase 4: Menus, game states, difficulty
- Phase 5: Optimization, balance, export

---

## ✅ Your First Tasks

### If You're a Developer
1. [ ] Read GAMEPLAY_SPECIFICATION.md
2. [ ] Read SYSTEM_ARCHITECTURE.md
3. [ ] Read Phase 1 of DEVELOPMENT_ROADMAP.md
4. [ ] Create `scripts/core/game_manager.gd`
5. [ ] Create `scripts/core/room_manager.gd`
6. [ ] Create `scripts/player/player.gd`
7. [ ] Create `scripts/ball/ball.gd`
8. [ ] Test: Player can move with arrow keys

### If You're an Architect
1. [ ] Read SYSTEM_ARCHITECTURE.md
2. [ ] Review the 13 core systems
3. [ ] Validate room layout and player roles
4. [ ] Check ball physics parameters

### If You're a Project Manager
1. [ ] Read DEVELOPMENT_ROADMAP.md
2. [ ] Break down Phase 1 into 5-day sprints
3. [ ] Identify dependencies
4. [ ] Plan resource allocation

---

## 🤔 Common Questions

**Q: Where do I start coding?**
A: Begin with Phase 1.1 in DEVELOPMENT_ROADMAP.md (RoomManager). Use @bmad-agent-dev for implementation help.

**Q: Do I need to know Godot?**
A: Basic understanding helps, but SYSTEM_ARCHITECTURE.md explains everything. Use Godot docs for reference.

**Q: How do I use BMAD agents?**
A: Read BMAD_AGENTS_GUIDE.md for examples. Quick start: `@bmad-agent-dev "Create RoomManager.gd"`

**Q: What if I find a mistake in the design?**
A: Great! Create an issue or use @bmad-agent-architect to discuss improvements.

**Q: How long does Phase 1 take?**
A: Estimated 1 week (40 hours) for experienced developer, longer for learning.

---

## 🚀 Next Steps

### Option A: Dive Into Details
👉 Read [GAMEPLAY_SPECIFICATION.md](GAMEPLAY_SPECIFICATION.md) (10 minutes)

### Option B: Start Implementing
👉 Read [SYSTEM_ARCHITECTURE.md](SYSTEM_ARCHITECTURE.md) (15 minutes)
👉 Read [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md) Phase 1 (20 minutes)
👉 Create first GDScript file

### Option C: Use AI Agents
👉 Read [BMAD_AGENTS_GUIDE.md](BMAD_AGENTS_GUIDE.md) (20 minutes)
👉 Ask an agent for help: `@bmad-agent-architect "Explain the game architecture"`

### Option D: Review Design
👉 Read [SYSTEM_ARCHITECTURE.md](SYSTEM_ARCHITECTURE.md)
👉 Provide design feedback

---

## 📚 Quick Reference

| Want to know about... | Read this... |
|----------------------|-------------|
| Game rules & controls | GAMEPLAY_SPECIFICATION.md |
| Technical systems | SYSTEM_ARCHITECTURE.md |
| Phase 1 tasks | DEVELOPMENT_ROADMAP.md |
| Using AI agents | BMAD_AGENTS_GUIDE.md |
| Godot help | https://docs.godotengine.org/4.x/ |
| GDScript help | https://docs.godotengine.org/4.x/tutorials/scripting/gdscript/ |

---

## 💡 Tips for Success

1. **Read the docs** - They're comprehensive and clear
2. **Use BMAD agents** - They accelerate development significantly
3. **Code incrementally** - Test after each small feature
4. **Follow the roadmap** - Don't skip phases or tasks
5. **Ask questions** - Use agents or project lead if stuck
6. **Keep it simple** - Start with MVP, add complexity later

---

## 🎉 You're Ready!

You have everything you need to build Projectyle. Choose your path above and get started!

**Questions?** Use agents:
```bash
@bmad-agent-architect "Explain [topic] for Projectyle"
@bmad-agent-dev "Help me implement [feature]"
@bmad-code-review "Review my [script_name].gd"
```

**Let's build Projectyle! 🚀🎮**

---

**Version**: 1.0  
**Last Updated**: 2026-11-27  
**Status**: Ready for Development
