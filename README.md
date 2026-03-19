# oxy-dev-config

Centralized Claude Code configuration for the Oxy organization.

## Structure

```
oxy-dev-config/
├── org/CLAUDE.md        # Org-wide standards → /etc/claude-code/CLAUDE.md
├── personal/CLAUDE.md   # Personal defaults → ~/.claude/CLAUDE.md
├── install.sh           # One-command setup
└── README.md
```

## How it works

Claude Code loads configuration from three layers (highest priority first):

| Layer | Location | Scope |
|-------|----------|-------|
| Managed policy | `/etc/claude-code/CLAUDE.md` | All projects, all users on machine. Cannot be excluded. |
| User | `~/.claude/CLAUDE.md` | All projects for this user. |
| Project | `./CLAUDE.md` in repo root | That project only. Committed to git with the project. |

The **org file** contains shared engineering standards (code quality, TypeScript, React, infrastructure conventions). Every Oxy developer gets these automatically.

The **personal file** contains individual workflow preferences. Developers can customize their own copy.

## Setup

```bash
git clone git@github.com:OxyHQ/oxy-dev-config.git
cd oxy-dev-config
chmod +x install.sh
./install.sh
```

## Updating

After pulling changes:

```bash
./install.sh
```

## Adding project-level config

For project-specific instructions (how to run, test, deploy), add a `CLAUDE.md` to that repo's root. It will be layered on top of the org and personal configs automatically.
