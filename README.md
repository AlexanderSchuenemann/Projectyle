# 🎮 Projectyle - 3-Player Air Hockey Game (Godot 4.7.2)

**A remake of the classic Amiga game Projectyle**

## 🎯 Game Overview

**Projectyle** is a 3-player air hockey arcade game with 5 interconnected rooms arranged in a cross pattern. Players compete to score goals while defending their own goal zones.

**Key Features:**
- ✅ 3 Players (each defends one goal zone)
- ✅ 5 Rooms (1 central arena + 4 directional rooms)
- ✅ Top-down perspective with soft camera follow
- ✅ Keyboard controls (Arrow Keys + Space)
- ✅ Physics-based ball system
- ✅ Real-time scoring for 3 teams

## 🏗️ Project Structure

```
Projectyle/
├── scenes/              # Godot scene files (.tscn)
├── scripts/             # GDScript files
│   ├── core/           # Core managers (GameManager, RoomManager, etc.)
│   ├── player/         # Player and input systems
│   ├── ball/           # Ball physics and goal detection
│   ├── ui/             # UI and HUD systems
│   └── managers/       # Specialized managers (Audio, Effects, Scoring)
├── assets/             # Sprites, sounds, fonts
├── GAMEPLAY_SPECIFICATION.md   # Complete game mechanics & rules
├── SYSTEM_ARCHITECTURE.md      # Technical system design
├── DEVELOPMENT_ROADMAP.md      # 5-phase development plan
├── BMAD_AGENTS_GUIDE.md        # Using AI agents for development
└── project.godot       # Godot project configuration
```

## 🛠️ Development Status

| Phase | Focus | Status | Timeline |
|-------|-------|--------|----------|
| **1** | Foundation (Rooms, Players, Ball, Camera) | 🔄 Ready | Week 1 |
| **2** | Gameplay (Goals, Scoring, Room Transitions) | ⏳ Pending | Week 2 |
| **3** | Polish (Graphics, Sounds, Effects) | ⏳ Pending | Week 3 |
| **4** | Game Flow (Menus, States, Difficulty) | ⏳ Pending | Week 4 |
| **5** | Optimization (Performance, Balance, Export) | ⏳ Pending | Week 5 |

## 🎮 Controls

| Key | Action |
|-----|--------|
| **↑** | Move Up |
| **↓** | Move Down |
| **←** | Move Left |
| **→** | Move Right |
| **SPACE** | Boost/Accelerate toward ball |
| **ESC** | Pause/Resume |
| **R** | Restart Round |
| **M** | Main Menu |

## 📚 Documentation

Start here for different roles:

- **New Developer?** → Read [GAMEPLAY_SPECIFICATION.md](GAMEPLAY_SPECIFICATION.md) (10 min)
- **Implementing Phase 1?** → Read [SYSTEM_ARCHITECTURE.md](SYSTEM_ARCHITECTURE.md) + [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md)
- **Using BMAD Agents?** → Read [BMAD_AGENTS_GUIDE.md](BMAD_AGENTS_GUIDE.md)

## 🚀 Quick Start

### Prerequisites
- **Godot 4.7.2** (download from https://godotengine.org)
- **GDScript** knowledge (basic scripting)
- **Git** for version control

### Setup
```bash
# 1. Clone or download the project
cd D:\Daten\Workspace\Projectyle

# 2. Open in Godot 4.7.2
# File → Open Project → Select this folder

# 3. Run the game
# Project → Run (F5)
```

## 🎯 Game Design

### Room Layout (Cross Pattern)
```
           ┌─────────┐
           │  OBEN   │
           │ (1 Tor) │
           └────┬────┘
                │
    ┌───────────┼───────────┐
    │           │           │
┌───┴───┐   ┌───┴───┐   ┌───┴───┐
│ LINKS │   │ MITTE │   │RECHTS │
│(1Tor) │───│(4Tore)│───│(1Tor) │
└───┬───┘   └───┬───┘   └───┬───┘
    │           │           │
    └───────────┼───────────┘
                │
           ┌────┴────┐
           │  UNTEN  │
           │(2 Tore) │
           └─────────┘
```

### Scoring System
- **Goal**: Ball enters opponent's goal zone = +1 point
- **Win Condition**: First team to 10 points (configurable)
- **Reset**: After goal, ball returns to center

### Player Roles
- **Player 1 (Top)**: Defends TOP goal
- **Player 2 (Right)**: Defends RIGHT goal
- **Player 3 (Left)**: Defends LEFT goal

## 📊 Technical Details

**Engine**: Godot 4.7.2 (GDScript)
**Physics**: Godot Physics2D
**Screen Size**: 800x600 pixels
**Target FPS**: 60 FPS
**Camera**: Soft-follow to ball (smooth motion)

**Physics Parameters**:
- Ball friction: 0.98/frame
- Ball elasticity: 0.85
- Max ball speed: 600 px/sec
- Player speed: 400 px/sec

## 🤖 AI-Assisted Development (BMAD)

This project uses **BMAD (Build More Architect Dreams)** agents for AI-assisted development.

**Available Agents:**
- 🏗️ **@bmad-agent-architect** - Design systems and architecture
- 👨‍💻 **@bmad-agent-dev** - Implement code
- 🕵️ **@bmad-code-review** - Review code quality
- ✅ **@bmad-qa** - Generate tests
- 👨‍💼 **@bmad-agent-pm** - Project management
- 🎨 **@bmad-ux-designer** - UI/UX design

**Example Usage:**
```
@bmad-agent-architect "Design the room management system for 5 interconnected rooms"
@bmad-agent-dev "Implement RoomManager.gd with cross-shaped room layout"
@bmad-code-review "Review player.gd for bugs and optimization"
```

See [BMAD_AGENTS_GUIDE.md](BMAD_AGENTS_GUIDE.md) for complete usage guide.

## 📋 Checklist - Phase 1

- [ ] RoomManager.gd created (loads and manages 5 rooms)
- [ ] Player.gd created (movement, rotation, boost)
- [ ] Ball.gd created (physics, friction, elasticity)
- [ ] CameraController.gd created (soft-follow)
- [ ] Basic test scenes created
- [ ] Game runs without errors (60 FPS)

## 🐛 Known Issues

None yet - project is in design phase.

## 📝 Contributing

1. Create a feature branch: `git checkout -b feature/room-manager`
2. Implement following DEVELOPMENT_ROADMAP.md
3. Test your changes
4. Commit: `git commit -m "Implement RoomManager for 5-room layout"`
5. Push and create Pull Request

## 🎉 Ready to Start?

1. Read [GAMEPLAY_SPECIFICATION.md](GAMEPLAY_SPECIFICATION.md) (understand game)
2. Read [SYSTEM_ARCHITECTURE.md](SYSTEM_ARCHITECTURE.md) (understand design)
3. Read [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md) (see Phase 1 tasks)
4. Begin Phase 1 implementation following the roadmap!

**Questions?** Use BMAD Agents for guidance:
```
@bmad-agent-architect "Explain the room management system for Projectyle"
```

---

**Version**: 1.0  
**Godot**: 4.7.2  
**Status**: Design Phase Complete → Ready for Phase 1 Implementation  
**Last Updated**: 2026-11-27
