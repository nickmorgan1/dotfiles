# dotfiles

Sets up a new Mac, and keeps the skills and instructions I use with AI apps in one place.

## New computer

Install [Homebrew](https://brew.sh), then:

```sh
git clone https://github.com/nickmorgan1/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

The installer links files into place, so edits in the repo take effect right away. It never replaces a real file: it reports it as skipped. Move that file aside and re-run to use the repo's copy. `--dry-run` shows what would change, and `--links-only` leaves Homebrew alone.

## What's here

| Path | Linked to |
| --- | --- |
| `ai/AGENTS.md` | `~/.claude/CLAUDE.md` |
| `ai/skills/<name>` | `~/.claude/skills/<name>` |
| `tmux/` | `~/.config/tmux` and `~/.tmux.conf` |
| `shell/alias.zsh` | sourced from `~/.zshrc` |
| `shell/starship.toml` | `~/.config/starship.toml` |
| `git/ignore` | `~/.config/git/ignore` |
| `vim/vimrc` | `~/.vimrc` |
| `Brewfile` | installed with `brew bundle` |

`.gitignore` is an allowlist, so a new top-level file or folder has to be added there before git will track it.

## Skills

Three skills carry most of the setup:

- `design-principles`: how to make decisions the request leaves open.
- `project-goals`: what success means for a project, and how to check it.
- `empirical-research`: how to settle a question or test an idea with evidence.

They stay generic. Each project keeps its own `docs/principles.md` and `docs/goals.md`, which win where they differ.

The rest are tools for one job: `grilling`, `writing`, `writing-for-agents`, `no-comment` and `no-prose`.

### Using them in each app

The installer covers one place: Claude Code running on this Mac, which includes local sessions in the Claude app's Code tab. [Cowork and cloud sessions don't read `~/.claude/skills`](https://code.claude.com/docs/en/skills), and neither do Gemini or Grok. Those need an upload:

```sh
ai/package-skills.sh
```

This writes each skill to `ai/dist/` as a folder and a `.zip`.

- **Claude** (chat, Projects, Duet, Cowork, cloud sessions): turn on code execution in Settings > Capabilities. Then open [Plugins](https://claude.ai/plugins), choose **Add > Upload plugin**, and pick a zip. If the sidebar shows **Customize** instead, use **Skills > + > Create skill > Upload a skill**. [Claude's skills help](https://support.claude.com/en/articles/12512180-use-skills-in-claude) has the current steps.
- **Gemini**: [create a skill](https://support.google.com/gemini?p=pn_skills) and select the skill's folder.
- **Grok**: upload at [grok.com/skills](https://grok.com/skills).
- **Grok Bot**: its docs describe no file upload. Paste the contents of `SKILL.md` into a chat and ask it to save them as a skill.

Claude Code also syncs skills from the Claude account it is signed in to, so an uploaded skill can show up there next to the linked one.

Uploads are copies, so upload again after changing a skill, and delete an app's copy when a skill is removed here. Skills marked `disable-model-invocation` only run in Claude Code when called by name. claude.ai rejects that setting, so the packaged copies leave it out and an app may start those skills by itself.
