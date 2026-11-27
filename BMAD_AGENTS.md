# BMAD Project Configuration for Projectyle

## About This File
This configuration initializes BMAD (Build More Architect Dreams) agents for AI-driven development of the Projectyle game.

## Skills Enabled

### Core Framework
- **bmad** - Main BMAD orchestration skill
- **bmod-core-tools** - Core tools and utilities
- **bmod-method** - BMAD Method and workflow management

### Development Agents
- **bmad-agent-dev** - Development agent for coding tasks
- **bmad-agent-architect** - Architecture and design decisions
- **bmad-agent-pm** - Project management
- **bmad-agent-po** - Product ownership
- **bmad-agent-ux-designer** - UX/UI design

### Development Tools
- **bmad-code-review** - Automated code review
- **bmad-build** - Build automation
- **bmad-build-auto** - Continuous build
- **bmad-architecture** - Architecture analysis and planning

### Quality & Testing
- **bmad-qa-generate-e2e-tests** - End-to-end test generation
- **bmad-eval** - Evaluation and assessment

### Creative & Collaboration
- **bmad-brainstorming** - Ideation and brainstorming
- **bmad-facilitate** - Facilitation and discussion management
- **bmad-party-mode** - Team collaboration mode
- **bmad-retrospective** - Sprint retrospectives

### Advanced Features
- **bmad-deep-recon** - Deep reconnaissance and analysis
- **bmad-shard-pro** - Sharded processing for large projects
- **bmad-walkthrough** - Code and feature walkthroughs
- **bmad-customize** - Customization framework
- **bmad-toolsmith** - Custom tool creation
- **bmod-toolsmith** - Tool module management

## Using BMAD in Projectyle

### Basic Commands
```bash
# Check BMAD status
npx bmad status

# Get help on available commands
npx bmad help

# Start a new initiative/epic
npx bmad create-initiative "Feature: Ball Physics Engine"

# Review code with BMAD
npx bmad code-review

# Generate architecture diagram
npx bmad architecture
```

### Workflow with Agents
1. **Planning Phase**: Use Agent PM and Agent PO for requirements
2. **Architecture Phase**: Agent Architect designs system structure
3. **Development Phase**: Agent Dev implements features
4. **Review Phase**: BMAD Code Review checks quality
5. **Testing Phase**: QA Agent generates E2E tests
6. **Retrospective**: Team reflection and improvements

### Integration Points
- **Git**: Automatically tracks artifacts and commits
- **Output**: All outputs go to `_bmad-output/` directory
- **Python Scripts**: Runs via `uv` for dependency management

## Customization
To customize agents or skills, modify this file or use:
```bash
npx bmad customize
```

## Documentation
- Official Docs: https://bmadcode.com/
- GitHub: https://github.com/bmad-code-org/BMAD-METHOD/
- Discord: https://discord.gg/gk8jAdXWmj

## Next Steps
1. Run `npx bmad status` to verify installation
2. Create your first initiative: `npx bmad create-initiative`
3. Use agents for different development phases
4. Run retrospectives at sprint endings

Happy AI-Driven Development! 🚀
