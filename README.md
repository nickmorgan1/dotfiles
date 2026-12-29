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

`ai/skills/` is the only copy. It works as a [plugin](https://claude.com/docs/plugins/overview) named `dotfiles`, and this repo is the marketplace that lists it.

**Claude (chat, Duet, Cowork, cloud sessions).** Set this up once:

1. Turn on code execution in **Settings > Capabilities**.
2. Open [Customize > Plugins](https://claude.ai/customize/plugins), choose **Add > Add marketplace**, and enter `nickmorgan1/dotfiles`.
3. Add the `dotfiles` plugin, and turn on **Sync automatically** for the marketplace.

Claude reads the default branch, so a change arrives after it is merged. **Check for updates** fetches it right away. If you uploaded any of these skills one by one, delete those copies.

**Claude Code on this Mac.** `install.sh` links each skill, so edits work without a merge. Once the plugin is on your Claude account it syncs to Claude Code too, and each skill is listed twice. To keep only the linked ones, run `claude plugin disable dotfiles@synced`. On a machine without this repo, run `/plugin install dotfiles --marketplace nickmorgan1/dotfiles`.

Type `/dotfiles:<skill>` to call a plugin skill by name, or `/<skill>` for a linked one.

**Gemini and Grok.** These need an upload. `ai/package-skills.sh` writes each skill to `ai/dist/` as a folder and a `.zip`.

- **Gemini**: [create a skill](https://support.google.com/gemini?p=pn_skills) and select the skill's folder.
- **Grok**: upload at [grok.com/skills](https://grok.com/skills).
- **Grok Bot**: its docs describe no file upload. Paste the contents of `SKILL.md` into a chat and ask it to save them as a skill.

Uploads are copies, so upload again after changing a skill, and delete an app's copy when a skill is removed here.
