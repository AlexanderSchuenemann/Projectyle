# Projectyle

A remake of the classic Atari ST/Amiga ball game **Projectyle**.

## About

Projectyle is a physics-based ball game where players control a paddle to keep a ball in play, destroying targets and scoring points.

## Project Setup

### Requirements

- **Godot Engine**: 4.7.2 or later
- **Git**: For version control
- **.NET 8.0** (optional, for C# scripting)

### Installation

1. **Clone or navigate to the project directory:**
   ```bash
   cd D:\Daten\Workspace\Projectyle
   ```

2. **Open the project in Godot:**
   ```bash
   godot
   ```
   Or open `D:\Daten\Workspace\Projectyle` as a project in the Godot editor.

3. **Run the project:**
   - Press `F5` or click the Play button in the Godot editor

## Project Structure

```
projectyle/
├── scenes/              # Godot scene files (.tscn)
│   └── main.tscn       # Main game scene
├── scripts/            # GDScript files
│   └── game_manager.gd # Main game controller
├── assets/
│   ├── sprites/        # 2D sprites and graphics
│   ├── sounds/         # Audio files
│   └── fonts/          # Custom fonts
├── project.godot       # Godot project configuration
└── README.md          # This file
```

## Development Roadmap

### Phase 1: Framework
- [x] Project initialization
- [ ] Basic ball physics
- [ ] Paddle controls
- [ ] Collision detection

### Phase 2: Gameplay
- [ ] Level system
- [ ] Score tracking
- [ ] Enemy/target blocks
- [ ] Power-ups

### Phase 3: Polish
- [ ] Graphics and animations
- [ ] Sound effects and music
- [ ] UI/HUD
- [ ] Game states (menu, playing, game over)

## Controls (Planned)

- **Arrow Keys** or **A/D**: Move paddle left/right
- **Space**: Launch ball / Start game
- **P**: Pause game
- **ESC**: Quit

## Building & Export

To export the game:

1. In Godot Editor: **Project** → **Export**
2. Configure export presets for Windows, Web, or other platforms
3. Click **Export** to build

## License

[To be determined]

## Credits

- **Original Game**: Projectyle by [Original Developer]
- **Remake**: Built with Godot Engine
