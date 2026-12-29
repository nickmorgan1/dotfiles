# dotfiles

Sets up a new Mac: shell, tmux, git, vim, apps, and the instructions Claude Code follows.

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
| `tmux/` | `~/.config/tmux` and `~/.tmux.conf` |
| `shell/alias.zsh` | sourced from `~/.zshrc` |
| `shell/starship.toml` | `~/.config/starship.toml` |
| `git/ignore` | `~/.config/git/ignore` |
| `vim/vimrc` | `~/.vimrc` |
| `Brewfile` | installed with `brew bundle` |

`.gitignore` is an allowlist, so a new top-level file or folder has to be added there before git will track it.

## Skills

My AI skills live in [agent-skills](https://github.com/nickmorgan1/agent-skills), a private repo that Claude installs as a plugin. Its README has the setup steps. Once the plugin is on your Claude account, it syncs to Claude Code on this Mac too, so the installer doesn't link any skills. It removes links that older versions of this repo made.

`ai/AGENTS.md` stays here because it is configuration for Claude Code. It relies on the `design-principles` and `writing` skills from that plugin.
