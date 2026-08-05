<p align="center">
  <b>Oxy engineering standards</b><br>
  How we write code, in one vendor neutral file that every AI coding agent and every human reads.
</p>

<p align="center">
  <img alt="AGENTS.md" src="https://img.shields.io/badge/format-AGENTS.md-440151?style=flat-square">
  <img alt="bun" src="https://img.shields.io/badge/package%20manager-bun-440151?style=flat-square&logo=bun&logoColor=white">
</p>

---

## The convention

**[`AGENTS.md`](AGENTS.md) is the single source of truth.** It is plain markdown with no vendor lock in: Claude Code, Codex, Cursor, Copilot and others read it directly.

Claude Code additionally reads `CLAUDE.md`, so each repository carries a shim whose only meaningful line is:

```
@AGENTS.md
```

Nothing else goes in `CLAUDE.md`. Two files that can disagree will eventually disagree, and the agent will follow the wrong one.

## Adopting it in a repository

```bash
curl -O https://raw.githubusercontent.com/OxyHQ/engineering/main/AGENTS.md
curl -O https://raw.githubusercontent.com/OxyHQ/engineering/main/CLAUDE.md
```

Commit both at the repository root. Add your project specific rules **below** the standards in your own `AGENTS.md`, or in a deeper `AGENTS.md` closer to the code they describe.

## How layering works

Agents load every `AGENTS.md` from the repository root down to the working directory and stack them. A file deeper in the tree therefore carries **only its own delta**.

| Level | Holds |
|---|---|
| Machine or home directory | Universal standards, the ones in this repo |
| Repository root | What this project is, its architecture, its non obvious rules |
| Subdirectory | Only what differs for that package or app |

Never copy a parent's section into a child. When the parent changes, the stale copy is what the agent follows.

## What belongs in these files, and what does not

<table>
<tr>
<td valign="top" width="50%">

**Yes**

- Durable rules and conventions
- Architecture decisions and their reasons
- Traps that cost someone a day, written as a rule
- Commands that are not guessable from the tree

</td>
<td valign="top" width="50%">

**No**

- Version numbers. `package.json` is the truth
- Changelogs or "fixed in commit X". Git is the truth
- Status updates and pending task lists
- Secrets, tokens, internal hostnames, infrastructure detail

</td>
</tr>
</table>

## Contributing

If a rule here cost you time, or is wrong, open a pull request. Rules that never get questioned turn into folklore.

Building on Oxy starts at the [platform repository](https://github.com/OxyHQ/oxy), and the ecosystem is listed on the [organisation page](https://github.com/OxyHQ).
