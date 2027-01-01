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

The installer covers one place: Claude Code running on this Mac, which includes local sessions in the Claude app's Code tab. [Cowork and cloud sessions don't read `~/.claude/skills`](https://code.claude.com/docs/en/skills), and neither do Gemini or Grok. Those need an upload:

```sh
ai/package-skills.sh
```

This writes each skill to `ai/dist/` as a folder and a `.zip`.

- **Claude** (chat, Cowork, cloud sessions): upload the zip at [claude.ai/customize/skills](https://claude.ai/customize/skills/yours).
- **Gemini**: [create a skill](https://support.google.com/gemini?p=pn_skills) and select the skill's folder.
- **Grok**: upload at [grok.com/skills](https://grok.com/skills).
- **Grok Bot**: its docs describe no file upload. Paste the contents of `SKILL.md` into a chat and ask it to save them as a skill.

Uploads are copies, so upload again after changing a skill. Skills marked `disable-model-invocation` only run in Claude Code when called by name. claude.ai rejects that setting, so the packaged copies leave it out and an app may start those skills by itself.
