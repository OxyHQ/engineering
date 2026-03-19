# engineering

Centralized [Claude Code](https://claude.ai/claude-code) configuration for the Oxy organization. One repo, one install — every Oxy developer gets the same engineering standards automatically.

## Prerequisites

- [Claude Code](https://claude.ai/claude-code) installed
- `sudo` access (for org-level config)

## Setup

```bash
git clone https://github.com/OxyHQ/engineering.git
cd engineering
./install.sh
```

To install only org standards (without overwriting your personal config):

```bash
./install.sh --org-only
```

## Structure

```
engineering/
├── org/CLAUDE.md        # Org-wide standards → /etc/claude-code/CLAUDE.md
├── personal/CLAUDE.md   # Personal defaults  → ~/.claude/CLAUDE.md
├── install.sh           # One-command setup
└── README.md
```

## How It Works

Claude Code loads configuration from three layers (highest priority first):

| Layer | Location | Scope |
|-------|----------|-------|
| Managed policy | `/etc/claude-code/CLAUDE.md` (Linux) or `/Library/Application Support/ClaudeCode/CLAUDE.md` (macOS) | All projects, all users on machine. Cannot be excluded. |
| User | `~/.claude/CLAUDE.md` | All projects for this user. Personal preferences. |
| Project | `./CLAUDE.md` in repo root | That project only. Committed to git with the project. |

- **`org/CLAUDE.md`** — Shared engineering standards: code quality, TypeScript, React, security, infrastructure conventions. Deployed to the managed policy location. Every Oxy developer gets these and they cannot be excluded.
- **`personal/CLAUDE.md`** — Sensible defaults for individual workflow preferences. Developers can customize their own copy after install.

## Updating

Pull the latest and re-run:

```bash
cd engineering
git pull
./install.sh
```

## Adding Project-Level Config

Each Oxy repo can have its own `CLAUDE.md` at the repo root for project-specific instructions. This is layered on top of org and personal configs automatically.

A good project-level `CLAUDE.md` should cover:

- What the project does (one-liner)
- How to install dependencies and run locally
- How to run tests
- Key architecture decisions specific to this project
- Any project-specific conventions that differ from org standards

Example:

```markdown
# Mention

Real-time social mention tracking service.

## Development

- `npm install` to install dependencies
- `npm run dev` to start the development server
- `npm test` to run the test suite

## Architecture

- Express API server with MongoDB (see org standards for DB naming)
- WebSocket layer for real-time mention delivery
- Redis for caching and pub/sub
```

## Uninstall

```bash
sudo rm /etc/claude-code/CLAUDE.md        # Linux
# sudo rm "/Library/Application Support/ClaudeCode/CLAUDE.md"  # macOS
rm ~/.claude/CLAUDE.md
```

## Contributing

1. Edit the relevant file in `org/` or `personal/`
2. Open a PR with a clear description of what changed and why
3. After merge, all developers should `git pull && ./install.sh`
