# Projectyle - Quick Start Guide

## 🎮 Getting Started

Your Projectyle game framework is now ready! Follow these steps to begin development.

### Step 1: Open the Project

**Option A - Using Godot Editor (Recommended):**
1. Open the Godot 4.7.2 editor
2. Click "Open Project"
3. Navigate to `D:\Daten\Workspace\Projectyle`
4. Click "Open & Edit"

**Option B - Command Line:**
```powershell
cd D:\Daten\Workspace\Projectyle
godot
```

### Step 2: Explore the Project Structure

- **`scenes/`** - All Godot scene files (.tscn)
  - `main.tscn` - Main game scene (entry point)
  
- **`scripts/`** - GDScript code
  - `game_manager.gd` - Main game controller
  
- **`assets/`** - Game resources
  - `sprites/` - Graphics and 2D art
  - `sounds/` - Audio effects and music
  - `fonts/` - Custom fonts

- **`project.godot`** - Project configuration (do not edit manually in most cases)

### Step 3: Run the Game

1. In Godot Editor, click the **Play** button (▶) or press **F5**
2. You should see the main scene with "Projectyle - Loading..." message
3. Check the **Output** console for initialization messages

### Next Steps for Development

#### Create the Ball Physics System
1. Create a new scene: Right-click in `scenes/` → New Scene
2. Add a CharacterBody2D node for the ball
3. Create a script: `scripts/ball.gd`
4. Implement physics and collision detection

#### Create the Paddle
1. Create a new scene for the paddle
2. Add a ColorRect or Sprite2D for visualization
3. Create a script: `scripts/paddle.gd`
4. Implement movement controls (Arrow Keys/A-D)

#### Create the Level System
1. Create block/brick scenes
2. Create a level manager script
3. Implement scoring and progression

#### Add UI/HUD
1. Create a UI scene for score display
2. Add game state management (Playing, Paused, GameOver)
3. Create pause and game-over screens

## 📋 Development Checklist

### Core Gameplay
- [ ] Ball physics and gravity
- [ ] Paddle movement and collision
- [ ] Ball-paddle interaction
- [ ] Level layout and block placement
- [ ] Block destruction on collision
- [ ] Score system

### Game Mechanics
- [ ] Ball launcher (press Space to launch)
- [ ] Lives/Ball counter
- [ ] Level progression
- [ ] Game over condition
- [ ] Pause functionality

### Polish
- [ ] Graphics and animations
- [ ] Sound effects
- [ ] Music
- [ ] Main menu
- [ ] Settings
- [ ] High score tracking

## 🎯 Useful Godot Shortcuts

| Action | Shortcut |
|--------|----------|
| Play | F5 |
| Pause | F7 |
| Stop | F8 |
| Reload Scene | F9 |
| Save | Ctrl+S |
| Undo | Ctrl+Z |
| Redo | Ctrl+Y |

## 📚 Resources

- **Godot Documentation**: https://docs.godotengine.org/
- **GDScript Guide**: https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/
- **Godot Physics**: https://docs.godotengine.org/en/stable/tutorials/physics/

## 🐛 Debugging

The game outputs messages to the **Output** console. Check there for:
- Initialization status
- Physics events
- Collision detections
- Errors and warnings

To add debug output:
```gdscript
print("Debug message: ", variable_name)
```

## ⚙️ Project Configuration

Current settings in `project.godot`:
- **Screen Resolution**: 800x600
- **Physics Ticks**: 60 per second
- **Rendering**: GL Compatibility (works on most systems)
- **Main Scene**: `res://scenes/main.tscn`

## 🚀 Next Session

When you return to development:
1. Open Godot
2. Click "Open Recent" and select Projectyle
3. Continue from where you left off

Your project is under version control with Git. Use these commands:
```bash
git status           # Check what changed
git add .            # Stage changes
git commit -m "..."  # Commit with message
git log --oneline    # View commit history
```

Happy coding! 🎮✨
