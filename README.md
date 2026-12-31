# Agent skills

Thomas's coding and review skills for Claude Code and Codex. Both agents read the same `SKILL.md` format, so one copy
serves both.

| Skill                                                | Use                                                                                    |
| ---------------------------------------------------- | -------------------------------------------------------------------------------------- |
| [code-quality](skills/code-quality/SKILL.md)         | Language-independent rules: names, function size, comments, abstraction, errors, tests |
| [pr-review](skills/pr-review/SKILL.md)               | What blocks a pull request, what does not, and how to report and recheck findings      |
| [python-style](skills/python-style/SKILL.md)         | Python style and Google-style docstrings                                              |
| [typescript-style](skills/typescript-style/SKILL.md) | TypeScript and JavaScript layout, JSDoc and lint/editor configuration                  |

Project rules stay in each repository's `AGENTS.md`; these skills hold what applies everywhere. A repository's
`AGENTS.md` should say when to load them, for example: "Before writing or reviewing code, use the `code-quality` skill
and the matching language skill."

## Install

```sh
./install.sh           # preview the links
./install.sh --apply   # create them
```

The script symlinks each folder under `skills/` to `~/.claude/skills/<name>` (Claude Code) and
`~/.agents/skills/<name>` (Codex). It never replaces an existing file or link; it reports a conflict instead and exits
nonzero. Edits in this repository take effect in new agent sessions without reinstalling. To uninstall, delete those
symlinks.

## Adding a skill

Create `skills/<name>/SKILL.md` with `name` and `description` frontmatter. The description decides when an agent loads
the skill, so say what it covers and when to use it. Run `./install.sh --apply` again to link the new folder.
