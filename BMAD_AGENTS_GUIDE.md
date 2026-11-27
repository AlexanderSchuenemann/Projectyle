# BMAD Agents - Developer Guide for Projectyle

## 🤖 Available Agents for Game Development

This guide shows how to use BMAD agents for different aspects of Projectyle development.

---

## 1. 🏗️ Agent Architect - System Design

**Best for**: Planning game systems, designing architecture, technical decisions

### Questions to Ask
```
"Design the ball physics system for Projectyle"
"Create architecture diagram for paddle-ball interaction"
"How should we structure the level manager?"
"Design a component-based approach for game objects"
```

### Output Examples
- Architecture diagrams
- System design documents
- Component specifications
- Interaction flow diagrams

### For Projectyle
1. Ball physics system design
2. Collision detection architecture
3. Level progression system
4. Score and state management

---

## 2. 👨‍💻 Agent Dev - Implementation

**Best for**: Writing code, implementing features, debugging, refactoring

### Questions to Ask
```
"Implement the ball physics script for Godot"
"Create a paddle movement controller"
"Fix the collision detection bug"
"Optimize the game loop performance"
```

### For Projectyle
1. Ball movement and physics
2. Paddle controls (Arrow Keys)
3. Block destruction logic
4. Score tracking
5. Game state management

### Tips
- Provide context from your scenes
- Ask for specific GDScript implementations
- Request performance optimizations

---

## 3. 🕵️ Code Review Agent - Quality Assurance

**Best for**: Checking code quality, finding bugs, security review

### How to Use
```bash
npx bmad code-review
```

### Questions to Ask
```
"Review my game_manager.gd script for bugs"
"Check for performance issues in ball.gd"
"Audit security and best practices"
"Suggest refactoring opportunities"
```

### For Projectyle
- Review physics calculations
- Check collision detection logic
- Verify memory management
- Optimize rendering

---

## 4. 🏭 Build Agent - Automation

**Best for**: Building project, creating exports, automation

### Commands
```bash
npx bmad build          # Trigger build
npx bmad build-auto     # Continuous build
```

### For Projectyle
- Build Godot project
- Export to multiple platforms
- Automate testing on build
- Package for distribution

---

## 5. ✅ QA Agent - Test Generation

**Best for**: Creating tests, E2E scenarios, test coverage

### Questions to Ask
```
"Generate E2E tests for ball physics"
"Create test cases for paddle collision"
"Test level progression system"
"Verify scoring system correctness"
```

### For Projectyle
1. Ball movement tests
2. Collision detection tests
3. Paddle response tests
4. Score update tests
5. Game state transitions

---

## 6. 👨‍💼 Project Manager Agent - Planning

**Best for**: Task breakdown, timeline, resource planning

### Questions to Ask
```
"Create a development plan for Projectyle MVP"
"Break down ball physics into tasks"
"Estimate timeline for core gameplay"
"Schedule sprint planning"
```

### For Projectyle
- Sprint planning
- Task breakdown
- Milestone definition
- Resource allocation

---

## 7. 📦 Product Owner Agent - Requirements

**Best for**: Requirements, features, user stories

### Questions to Ask
```
"Define user stories for ball physics"
"Create acceptance criteria for paddle controls"
"List MVP features for Projectyle"
"Prioritize features by importance"
```

### For Projectyle
- MVP definition
- Feature prioritization
- Acceptance criteria
- User story creation

---

## 8. 🎨 UX Designer Agent - User Experience

**Best for**: UI/UX design, user experience, visual design

### Questions to Ask
```
"Design the game menu UI"
"Create HUD layout for score display"
"Design pause screen"
"Define color scheme and visual style"
```

### For Projectyle
- Main menu design
- HUD/UI layout
- Game over screen
- Pause menu
- Visual feedback design

---

## 9. 💡 Brainstorming Agent - Ideation

**Best for**: Creative thinking, feature ideas, problem solving

### Questions to Ask
```
"Suggest power-up ideas for Projectyle"
"Brainstorm level design concepts"
"Creative game mechanic variations"
"Enemy/obstacle ideas"
```

### For Projectyle
- Gameplay mechanics
- Level design ideas
- Visual style options
- Feature enhancements

---

## 🔄 Typical Development Workflow

### Day 1: Architecture Planning
1. **Architect Agent**: Design ball physics system
   ```
   "Design ball physics with gravity, friction, and collisions"
   ```

2. **PM Agent**: Create development plan
   ```
   "Create sprint plan for physics implementation"
   ```

3. **UX Designer Agent**: Design UI
   ```
   "Design game UI mockup"
   ```

### Day 2-3: Implementation
1. **Dev Agent**: Implement physics
   ```
   "Implement ball.gd script with physics"
   ```

2. **Dev Agent**: Implement paddle
   ```
   "Create paddle.gd with keyboard controls"
   ```

3. **Code Review Agent**: Review code
   ```
   "Review ball.gd for bugs and optimization"
   ```

### Day 4: Testing
1. **QA Agent**: Generate tests
   ```
   "Create tests for ball physics and collisions"
   ```

2. **Dev Agent**: Fix issues
   ```
   "Fix collision detection bug"
   ```

### Day 5: Retrospective
1. **Retrospective Agent**: Team reflection
   ```
   "Run sprint retrospective"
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
@bmad-agent-dev "Your question"
@bmad-agent-architect "Your question"
@bmad-code-review "Your code"

# Create initiative
npx bmad create-initiative "Feature: Ball Physics"

# View artifacts
ls _bmad-output/

# Access agent skills
ls .agents/skills/
```

---

## 🎯 Recommended Agent for Each Game Feature

### Ball Physics
- **Primary**: Agent Architect (design), Agent Dev (implement)
- **Support**: Code Review, QA Agent (testing)

### Paddle Control
- **Primary**: Agent Dev (implement)
- **Support**: Code Review, Agent Architect (optimization)

### Level Management
- **Primary**: Agent Architect (design), Agent Dev (implement)
- **Support**: Agent PM (planning)

### Scoring System
- **Primary**: Agent Dev (implement), Code Review
- **Support**: QA Agent (testing)

### UI/Menu
- **Primary**: UX Designer, Agent Dev
- **Support**: Brainstorming (design ideas)

### Game States
- **Primary**: Agent Architect (design), Agent Dev (implement)
- **Support**: Code Review

---

## 📝 Tips for Working with Agents

1. **Be Specific**: Provide clear requirements and context
2. **Show Code**: When asking for review, paste your code
3. **Ask Follow-ups**: "Can you also..." or "How would you..."
4. **Request Examples**: "Show me an example of..."
5. **Iterate**: Build on agent suggestions
6. **Document Decisions**: Keep records of architecture choices

### Example Interaction
```
User: "Design the ball collision system"
Architect: [Provides design with diagrams]

User: "Can you also include physics for bouncing?"
Architect: [Enhanced design with physics]

User: "Now implement this in GDScript"
Dev: [Provides complete ball.gd script]

User: "Review this code for performance"
Review: [Performance analysis and suggestions]
```

---

## 🚀 Starting Your First Initiative

```bash
# 1. Create initiative
npx bmad create-initiative "Projectyle MVP Phase 1"

# 2. Ask Architect to design
# In Copilot: @bmad-agent-architect "Design game architecture"

# 3. Ask PM to plan
# In Copilot: @bmad-agent-pm "Create sprint plan"

# 4. Begin implementation
# In Copilot: @bmad-agent-dev "Implement ball physics"

# 5. Regular code reviews
# In Copilot: @bmad-code-review "Review my implementation"

# 6. Generate tests
# In Copilot: @bmad-qa "Create E2E tests for ball physics"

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
- Ask agents to review files in your project
- Provide scene or script names
- Share error messages or logs

---

## 📚 Resources for Each Agent

**General BMAD**: https://bmadcode.com/
**Documentation**: https://docs.bmad-method.org/
**GitHub**: https://github.com/bmad-code-org/BMAD-METHOD/
**Discord**: https://discord.gg/gk8jAdXWmj

---

## 🎉 Get Started Now!

1. Open VS Code with Projectyle folder
2. Enable Copilot
3. Try your first agent command:
   ```
   @bmad-agent-architect "Design the ball physics system"
   ```

4. Use the output to guide your implementation

Happy AI-Driven Development! 🚀🎮

