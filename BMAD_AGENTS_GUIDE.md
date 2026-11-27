# BMAD Agents - Developer Guide for Projectyle

## 🤖 Available Agents for Projectyle Game Development

This guide shows how to use BMAD agents for different aspects of Projectyle development (3-Player Air Hockey).

---

## 1. 🏗️ Agent Architect - System Design

**Best for**: Planning game systems, designing architecture, technical decisions

### Questions to Ask
```
"Design the room management system for 5 interconnected rooms"
"Create architecture for 3-player physics interaction"
"How should we structure ball transitions between rooms?"
"Design the goal detection system for each room's targets"
```

### Output Examples
- Architecture diagrams for multi-room layouts
- System design for 3-player synchronization
- Component specifications for room connections
- Interaction flow diagrams for player-ball-goal mechanics

### For Projectyle
1. Room management system design
2. 3-Player simultaneous control architecture
3. Ball physics engine with multi-room transitions
4. Goal detection and scoring across 5 rooms
5. Camera soft-follow system design

---

## 2. 👨‍💻 Agent Dev - Implementation

**Best for**: Writing code, implementing features, debugging, refactoring

### Questions to Ask
```
"Implement the RoomManager.gd for 5-room cross layout"
"Create Player.gd with arrow-key movement and ball-facing rotation"
"Implement ball physics with room-to-room transitions"
"Create the goal detection system for multi-room scoring"
```

### For Projectyle
1. Room management and scene loading
2. Player movement (arrow keys) + auto-rotation to ball
3. Ball physics engine (friction, elasticity, velocity)
4. Room transition logic (ball crosses boundaries)
5. Goal detection and scoring for 3 teams
6. Camera soft-follow implementation
7. Game state machine (Menu→Play→GameOver)
8. HUD and UI systems

### Tips
- Provide room layout diagrams
- Ask for specific GDScript implementations
- Request performance optimizations for 60 FPS
- Ask for 3-player input handling examples

---

## 3. 🕵️ Code Review Agent - Quality Assurance

**Best for**: Checking code quality, finding bugs, security review

### How to Use
```bash
npx bmad code-review
```

### Questions to Ask
```
"Review my room_manager.gd for proper resource cleanup"
"Check for physics calculation errors in ball.gd"
"Verify 3-player input handling doesn't have race conditions"
"Audit goal detection logic for edge cases"
```

### For Projectyle
- Review room transition logic
- Check collision detection accuracy
- Verify 3-player synchronization
- Performance profiling (60 FPS target)
- Memory management (room loading/unloading)
- Input handling thread safety

---

## 4. 🏭 Build Agent - Automation

**Best for**: Building project, creating exports, automation

### Commands
```bash
npx bmad build          # Trigger Godot build
npx bmad build-auto     # Continuous build on changes
```

### For Projectyle
- Build Godot 4.7.2 project
- Export to Windows/Linux/Mac
- Run automated tests
- Performance benchmarking
- Asset optimization

---

## 5. ✅ QA Agent - Test Generation

**Best for**: Creating tests, E2E scenarios, test coverage

### Questions to Ask
```
"Generate tests for room transitions"
"Create test cases for 3-player collision detection"
"Test scoring system with all goal combinations"
"Verify camera soft-follow accuracy"
```

### For Projectyle
1. Room transition tests (ball crossing boundaries)
2. Player movement and rotation tests
3. Ball physics simulation tests
4. Goal detection and scoring tests
5. Camera follow tests
6. 3-player input handling tests
7. Game state transition tests
8. Win condition tests

---

## 6. 👨‍💼 Project Manager Agent - Planning

**Best for**: Task breakdown, timeline, resource planning

### Questions to Ask
```
"Create sprint breakdown for Projectyle Phase 1"
"Estimate timeline for 5-room system implementation"
"Schedule dependencies for physics vs room management"
"Plan parallel development for 3-player systems"
```

### For Projectyle
- Sprint planning for Phase 1-5
- Task dependencies (rooms→players→physics→camera)
- Milestone definition
- Risk assessment
- Resource allocation

---

## 7. 📦 Product Owner Agent - Requirements

**Best for**: Requirements, features, user stories

### Questions to Ask
```
"Define user stories for 3-player gameplay"
"Create acceptance criteria for room transitions"
"List MVP features for Projectyle MVP"
"Prioritize features: core vs nice-to-have"
```

### For Projectyle
- MVP definition (Phase 1-2 features)
- Feature prioritization
- Acceptance criteria for each system
- User story creation for each game mechanic
- Difficulty/balance requirements

---

## 8. 🎨 UX Designer Agent - User Experience

**Best for**: UI/UX design, user experience, visual design

### Questions to Ask
```
"Design the main menu for Projectyle"
"Create HUD layout for 3-player scores"
"Design pause screen and game over screen"
"Define color scheme and visual style for arcade game"
```

### For Projectyle
- Main menu design
- HUD/UI layout (3-player score display)
- Game over screen
- Pause menu
- Visual feedback for scoring
- Room transition visual effects
- Color schemes for 3 teams

---

## 9. 💡 Brainstorming Agent - Ideation

**Best for**: Creative thinking, feature ideas, problem solving

### Questions to Ask
```
"Suggest power-up ideas for Projectyle"
"Brainstorm special room mechanics"
"Creative game modes for 3 players"
"Visual style options for retro arcade game"
```

### For Projectyle
- Gameplay mechanics variations
- Room design ideas
- Power-up systems
- Game modes (cooperative vs competitive)
- Visual style options (retro vs modern)
- Sound/music direction

---

## 🔄 Typical Development Workflow

### Phase 1: Foundation (Week 1)

#### Day 1: Architecture Planning
1. **Architect Agent**: Design room and player systems
   ```
   "Design a 5-room cross-shaped arena with centralized ball physics"
   "Create architecture for 3-player simultaneous control"
   ```

2. **PM Agent**: Create development plan
   ```
   "Create sprint plan for Projectyle Phase 1 (rooms, players, ball, camera)"
   ```

3. **UX Designer Agent**: Design UI
   ```
   "Design game UI for 3-player HUD and menus"
   ```

#### Day 2-3: Implementation
1. **Dev Agent**: Implement room system
   ```
   "Implement RoomManager.gd with 5-room cross layout and transitions"
   ```

2. **Dev Agent**: Implement players
   ```
   "Create Player.gd with arrow-key movement, ball-facing rotation, and boost"
   ```

3. **Dev Agent**: Implement ball physics
   ```
   "Implement Ball.gd with Godot Physics2D, friction, elasticity, room transitions"
   ```

4. **Code Review Agent**: Review implementations
   ```
   "Review room_manager.gd, player.gd, and ball.gd for bugs and optimization"
   ```

#### Day 4: Testing
1. **QA Agent**: Generate tests
   ```
   "Create tests for room transitions, player movement, and ball physics"
   ```

2. **Dev Agent**: Fix issues
   ```
   "Fix ball clipping through walls in room transitions"
   ```

#### Day 5: Polish & Retrospective
1. **Dev Agent**: Implement camera
   ```
   "Implement soft-follow camera that tracks ball within room bounds"
   ```

2. **Retrospective Agent**: Team reflection
   ```
   "Run sprint retrospective for Phase 1 completion"
   ```

---

### Phase 2: Gameplay Mechanics (Week 2)

1. **Architect Agent**: Design goal and scoring systems
   ```
   "Design goal detection for 5 rooms with different goal configurations"
   "Create scoring system for 3-player teams"
   ```

2. **Dev Agent**: Implement goals and scoring
   ```
   "Implement GoalDetector.gd and ScoringSystem.gd"
   "Create ball reset and score update logic"
   ```

3. **Dev Agent**: Implement 3-player synchronization
   ```
   "Implement PlayerManager.gd for coordinating 3 simultaneous players"
   ```

4. **QA Agent**: Generate gameplay tests
   ```
   "Create tests for goal detection and scoring across all rooms"
   ```

---

## 💬 Quick Commands Reference

```bash
# Check BMAD status
npx bmad status

# Get help
npx bmad help

# Run specific agent (via Copilot/IDE)
# In VS Code Copilot, use:
@bmad-agent-dev "Implement RoomManager.gd for 5-room layout"
@bmad-agent-architect "Design 3-player ball physics system"
@bmad-code-review "Review my player.gd implementation"

# View artifacts
ls _bmad-output/

# Access agent skills
ls .agents/skills/
```

---

## 🎯 Recommended Agent for Each Game Feature

### Room Management (5-Room Cross Layout)
- **Primary**: Agent Architect (design), Agent Dev (implement)
- **Support**: Code Review, QA Agent (testing)
- **Example**: @bmad-agent-dev "Create RoomManager.gd with cross-shaped room connections"

### Player Control (3-Player, Arrow Keys + Space)
- **Primary**: Agent Dev (implement)
- **Support**: Code Review, QA Agent (input handling tests)
- **Example**: @bmad-agent-dev "Implement Player.gd with arrow movement and ball-facing rotation"

### Ball Physics (Friction, Elasticity, Room Transitions)
- **Primary**: Agent Architect (physics design), Agent Dev (implement)
- **Support**: Code Review, QA Agent (physics simulation tests)
- **Example**: @bmad-agent-dev "Implement Ball.gd with Physics2D and room-to-room transitions"

### Goal Detection & Scoring (3 Teams)
- **Primary**: Agent Architect (design), Agent Dev (implement)
- **Support**: Code Review, QA Agent (goal detection edge cases)
- **Example**: @bmad-agent-dev "Create GoalDetector.gd for 5-room goal zones and ScoringSystem.gd"

### Camera System (Soft-Follow)
- **Primary**: Agent Dev (implement)
- **Support**: Code Review
- **Example**: @bmad-agent-dev "Implement CameraController.gd with soft-follow to ball"

### Game States & Flow
- **Primary**: Agent Architect (design), Agent Dev (implement)
- **Support**: Code Review
- **Example**: @bmad-agent-dev "Create GameStateManager.gd with Menu→Countdown→Playing→GameOver states"

### UI/HUD (3-Player Scores)
- **Primary**: UX Designer, Agent Dev
- **Support**: Brainstorming (design ideas)
- **Example**: @bmad-agent-dev "Create HUD.gd with 3-player score display"

### Testing & QA
- **Primary**: QA Agent (test generation)
- **Secondary**: Dev Agent (implementing fixes)
- **Example**: @bmad-qa "Generate E2E tests for room transitions and ball physics"

---

## 📝 Tips for Working with Agents

1. **Be Specific**: Provide clear requirements and room layout details
2. **Show Code**: When asking for review, paste your scripts and scene trees
3. **Ask Follow-ups**: "Can you also handle ball bouncing physics?" or "How would you optimize this?"
4. **Request Examples**: "Show me an example of room.tscn structure"
5. **Iterate**: Build on agent suggestions
6. **Document Decisions**: Keep records of architecture choices
7. **Use Diagrams**: Share room layout ASCII diagrams for clarity

### Example Interaction
```
User: "Design the ball collision system for 5 rooms"
Architect: [Provides design with room-transition diagrams]

User: "Can you also include physics for bouncing off players?"
Architect: [Enhanced design with ball-player collision physics]

User: "Now implement this in GDScript as Ball.gd"
Dev: [Provides complete ball.gd script with Physics2D]

User: "Review this code for performance and edge cases"
Review: [Performance analysis and room-transition edge case fixes]

User: "Create tests for ball physics and room transitions"
QA: [Test suite with physics and transition scenarios]
```

---

## 🚀 Starting Your First Phase 1 Initiative

```bash
# 1. Create initiative
npx bmad create-initiative "Projectyle Phase 1 - Foundation"

# 2. Ask Architect to design systems
# In Copilot: @bmad-agent-architect "Design 5-room layout with player and ball systems"

# 3. Ask PM to plan
# In Copilot: @bmad-agent-pm "Create sprint plan for Phase 1 (rooms, players, ball, camera)"

# 4. Begin implementation with Dev
# In Copilot: @bmad-agent-dev "Implement RoomManager.gd for cross-shaped room layout"
# In Copilot: @bmad-agent-dev "Implement Player.gd with arrow-key movement and ball-facing"
# In Copilot: @bmad-agent-dev "Implement Ball.gd with Physics2D and room transitions"

# 5. Regular code reviews
# In Copilot: @bmad-code-review "Review room_manager.gd for bugs and optimization"

# 6. Generate tests
# In Copilot: @bmad-qa "Create tests for room transitions and player physics"

# 7. End of sprint retrospective
npx bmad retrospective
```

---

## ❓ Troubleshooting

### Agent not responding
- Ensure BMAD is properly installed: `npx bmad status`
- Check you're using correct syntax in your IDE
- Verify Python 3.10+ is installed: `uv python list`

### Output not appearing
- Check `_bmad-output/` directory
- Review git commits for changes

### Need more context
- Ask agents to review specific files (room.gd, player.gd, etc.)
- Provide scene tree structure
- Share error messages or logs
- Describe the 5-room layout visually

---

## 📚 Resources

**General BMAD**: https://bmadcode.com/
**Godot Documentation**: https://docs.godotengine.org/4.x/
**GitHub**: https://github.com/bmad-code-org/BMAD-METHOD/
**Discord**: https://discord.gg/gk8jAdXWmj

---

## 🎉 Get Started Now!

1. Open VS Code with Projectyle folder
2. Enable Copilot
3. Try your first agent command:
   ```
   @bmad-agent-architect "Design the 5-room cross-shaped arena with 3-player physics"
   ```

4. Use the output to guide your implementation

Happy AI-Driven Projectyle Development! 🚀🎮⚽

