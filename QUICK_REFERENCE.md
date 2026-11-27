# 📋 Projectyle - Quick Reference Card

## 🎯 At A Glance

**Project**: Projectyle - Atari ST/Amiga Ball Game Remake  
**Location**: `D:\Daten\Workspace\Projectyle`  
**Status**: ✅ Ready for Development  
**Last Updated**: November 27, 2026

---

## 🚀 Start Developing (3 Options)

### 1️⃣ Godot Game Development
```bash
godot
# F5 = Run | F6 = Run Scene | F7 = Pause | F9 = Reload
```

### 2️⃣ AI-Assisted Development (VS Code + Copilot)
```bash
code .
# Use @bmad-agents for development assistance
```

### 3️⃣ BMAD Command Line
```bash
npx bmad help
npx bmad status
npx bmad create-initiative "Feature Name"
```

---

## 📚 Documentation Roadmap

```
START HERE!
    ↓
START_HERE.md (Quick overview)
    ↓
Choose your path:
    
Path A: Pure Godot Development
    ↓
    QUICKSTART.md (Godot guide)
    
Path B: AI-Assisted Development  
    ↓
    BMAD_AGENTS_GUIDE.md (AI agents)
    
Path C: Full Framework Details
    ↓
    BMAD_INSTALLATION.md (Framework)
```

---

## 🤖 Available BMAD Agents

| Agent | Use For | Command |
|-------|---------|---------|
| **Architect** | System design | `@bmad-agent-architect "Design..."` |
| **Dev** | Implementation | `@bmad-agent-dev "Implement..."` |
| **Code Review** | Quality checks | `@bmad-code-review "Review..."` |
| **QA** | Test generation | `@bmad-qa "Create tests..."` |
| **PM** | Project management | `@bmad-agent-pm "Plan..."` |
| **UX Designer** | UI/UX design | `@bmad-agent-ux "Design UI..."` |
| **Brainstorm** | Creative ideas | `@bmad-brainstorming "Suggest..."` |

**+ 25 More Specialized Agents!**

---

## 🎮 Game Development Structure

```
Projectyle/
├── scenes/
│   └── main.tscn          ← Main game scene
├── scripts/
│   └── game_manager.gd    ← Game controller
├── assets/
│   ├── sprites/           ← Graphics
│   ├── sounds/            ← Audio
│   └── fonts/             ← Fonts
└── project.godot          ← Configuration
```

---

## 📂 BMAD Components

```
_bmad/                      ← BMAD Runtime (auto-managed)
├── config.toml
├── modules.toml
├── custom/
├── modules/
└── output/

_bmad-output/              ← Artifacts & results

.agents/skills/            ← 32 AI skills

.bmad.toml                 ← Configuration
```

---

## ⌨️ Common Commands

```bash
# Godot
godot                      # Open Godot
# In editor: F5 = Play, F7 = Pause, F8 = Stop

# BMAD
npx bmad status            # Check installation
npx bmad help              # Get help
npx bmad create-initiative "Name"  # Create epic

# Git
git status                 # Check status
git add .                  # Stage changes
git commit -m "..."        # Commit
git log --oneline          # View history

# Project
npm install                # Install dependencies
npm update                 # Update packages
code .                     # Open VS Code
```

---

## 🎯 Development Workflow

### Week 1: Ball Physics
1. Use @bmad-agent-architect → Design physics system
2. Use @bmad-agent-dev → Implement ball.gd
3. Use @bmad-code-review → Quality check
4. Use @bmad-qa → Generate tests

### Week 2: Paddle & Controls
1. Design paddle system (Architect)
2. Implement paddle.gd (Dev)
3. Add keyboard input
4. Test and review

### Week 3: Gameplay
1. Add blocks/targets
2. Implement scoring
3. Add level progression
4. Polish mechanics

### Week 4: Polish
1. Graphics & animations
2. Sound & music
3. UI & menus
4. Export to platforms

---

## 🔧 Key Technologies

- **Godot 4.7.2** - Game engine
- **GDScript** - Game scripting language
- **BMAD v6.12.4** - AI agents framework
- **Python 3.10.21** - Script engine
- **Git** - Version control
- **Node.js** - Runtime

---

## 📊 Agent Selection Guide

**For Architecture Questions:**
- Use @bmad-agent-architect
- Ask about system design, component structure

**For Implementation:**
- Use @bmad-agent-dev
- Ask for code, scripts, features

**For Quality Assurance:**
- Use @bmad-code-review
- Ask to review code, check for bugs

**For Testing:**
- Use @bmad-qa-generate-e2e-tests
- Ask for unit tests, integration tests

**For Project Planning:**
- Use @bmad-agent-pm
- Ask for timelines, task breakdown

**For Creative Ideas:**
- Use @bmad-brainstorming
- Ask for feature ideas, mechanics

---

## 🆘 Troubleshooting

| Issue | Solution |
|-------|----------|
| Godot won't open | `godot --help` or check installation |
| BMAD not responding | `npx bmad status` to verify |
| Agent not available | Check @bmad-skills are installed |
| Git errors | Use `git status` to debug |
| Performance issues | Use @bmad-code-review for optimization |

---

## 📌 Important Files

| File | Purpose |
|------|---------|
| project.godot | Godot configuration |
| .bmad.toml | BMAD configuration |
| game_manager.gd | Main game controller |
| main.tscn | Main game scene |
| START_HERE.md | Quick start guide |
| QUICKSTART.md | Detailed guide |

---

## 🌐 Resources

- **Godot**: https://docs.godotengine.org/
- **BMAD**: https://bmadcode.com/
- **GitHub**: https://github.com/bmad-code-org/BMAD-METHOD/
- **Discord**: https://discord.gg/gk8jAdXWmj

---

## 💡 Pro Tips

1. **Always read START_HERE.md first** - It has everything you need
2. **Use @bmad agents for hard problems** - They save hours of work
3. **Commit frequently to Git** - Keeps your work safe
4. **Test early and often** - Catch bugs before they multiply
5. **Ask agents for examples** - They provide working code

---

## ✅ Verification Checklist

Before starting:
- [ ] Read START_HERE.md
- [ ] Run `npx bmad status` (shows ✅)
- [ ] Run `godot` (opens successfully)
- [ ] Run `git log --oneline` (shows commits)
- [ ] All 5 key directories exist

---

## 🎉 You're Ready!

**Everything is installed and configured.**
**Start building your game now!**

```bash
cd D:\Daten\Workspace\Projectyle
# Choose your method:
godot              # Traditional development
# OR
code .             # AI-assisted development
```

---

**Questions?** Check the documentation files or visit BMAD Discord  
**Happy Developing!** 🚀🎮
