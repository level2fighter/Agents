# Agents

Custom Claude Code agents and skills.

## Layout

```
.claude/
  agents/      one .md file per agent (YAML frontmatter + system prompt)
  skills/      one folder per skill, each with a SKILL.md
install.ps1    copies agents and skills into ~/.claude so they work in any project
```

## Agents

| Agent | What it does |
|---|---|
| `secretary` | Takes prompts and dictation, fixes grammar and spelling, removes repeats, organizes ideas by topic, and keeps them in an artifact named for the session. Adds no ideas of its own. Asks when something is unclear and points out contradictions. |

## Using an agent

**Inside this repo:** the agents in `.claude/agents/` are picked up automatically.

**Everywhere:** run `./install.ps1` once (and again after changes) to copy them to `~/.claude/agents` and `~/.claude/skills`.

**As the whole session** (best for the Secretary, since it keeps one document across many turns):

```
claude --agent secretary
```

You can also ask for it inside a normal session ("use the secretary agent"), but then it runs as a background subagent, which suits one-off cleanup better than an ongoing dictation session.
