# Agents

Custom Claude Code agents and skills.

## Layout

```
.claude/
  agents/      one .md file per agent (YAML frontmatter + system prompt)
  skills/      one folder per skill, each with a SKILL.md
install.ps1    links agents and skills into ~/.claude so they work in any project
```

## Agents

| Agent | What it does |
|---|---|
| `advent-quest-episode-agent` | Writes draft Advent Quest episodes. Takes a request, pitches an outline for approval, then writes the episode to the season defaults as a new tab in the Advent Quest Rules doc and updates the doc's Season Tracker. |
| `secretary` | Takes prompts and dictation, fixes grammar and spelling, removes repeats, organizes ideas by topic, and keeps them in an artifact named for the session. Adds no ideas of its own. Asks when something is unclear and points out contradictions. |

## Using an agent

**Inside this repo:** the agents in `.claude/agents/` are picked up automatically.

**Everywhere:** run `./install.ps1` once. It links `~/.claude/agents` to this repo's agents folder and links each skill folder into `~/.claude/skills`, so edits here apply in every Claude Code session right away. New agents need nothing more. Re-run it after adding a new skill.

**As the whole session** (best for the Secretary, since it keeps one document across many turns):

```
claude --agent secretary
```

You can also ask for it inside a normal session ("use the secretary agent"), but then it runs as a background subagent, which suits one-off cleanup better than an ongoing dictation session.
