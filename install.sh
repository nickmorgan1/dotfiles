#!/usr/bin/env bash
# Set up a Mac from this repository. Safe to re-run.
# Existing real files are never replaced: they are reported and skipped.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
CLAUDE_HOME="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
DRY_RUN=0
LINKS_ONLY=0
SKIPPED=0

usage() {
  cat <<'EOF'
Usage: install.sh [--links-only] [--dry-run]

  --links-only  link config files, but do not run Homebrew
  --dry-run     print what would change, and change nothing
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --links-only) LINKS_ONLY=1 ;;
    --dry-run) DRY_RUN=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "unknown argument: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

run() {
  [[ "$DRY_RUN" == 1 ]] || "$@"
}

skip() {
  echo "skip    $1" >&2
  SKIPPED=$((SKIPPED + 1))
}

# True for a link into this repository, or a link whose target is gone.
replaceable_link() {
  [[ -L "$1" ]] || return 1
  [[ ! -e "$1" ]] && return 0
  case "$(readlink "$1")" in
    "$ROOT"/*) return 0 ;;
    *) return 1 ;;
  esac
}

link() {
  local src="$ROOT/$1" dest="$2"

  if [[ "$src" -ef "$dest" ]]; then
    echo "ok      $dest"
  elif replaceable_link "$dest"; then
    echo "relink  $dest"
    run ln -sfn "$src" "$dest"
  elif [[ -e "$dest" || -L "$dest" ]]; then
    skip "$dest already exists; move it aside and re-run to use the repo's copy"
  else
    echo "link    $dest"
    run mkdir -p "$(dirname "$dest")"
    run ln -s "$src" "$dest"
  fi
}

remove_dead_link() {
  if [[ -L "$1" && ! -e "$1" ]]; then
    case "$(readlink "$1")" in
      "$ROOT"/*)
        echo "remove  $1"
        run rm "$1"
        ;;
    esac
  fi
}

# Finder can leave a .DS_Store that keeps a deleted skill's folder around, so
# a skill exists only if its SKILL.md does.
remove_retired_skill_link() {
  [[ -L "$1" && ! -e "$1/SKILL.md" ]] || return 0
  case "$(readlink "$1")" in
    "$ROOT"/*)
      echo "remove  $1"
      run rm "$1"
      ;;
  esac
}

link_skills() {
  local skill entry

  remove_dead_link "$CLAUDE_HOME/skills"
  for entry in "$CLAUDE_HOME/skills"/*; do
    [[ -e "$ROOT/ai/skills/$(basename "$entry")/SKILL.md" ]] || remove_retired_skill_link "$entry"
  done
  for skill in "$ROOT/ai/skills"/*/SKILL.md; do
    skill="$(basename "$(dirname "$skill")")"
    link "ai/skills/$skill" "$CLAUDE_HOME/skills/$skill"
  done
}

hook_up_zsh() {
  local zshrc="$HOME/.zshrc"

  if grep -qs 'shell/alias\.zsh' "$zshrc"; then
    echo "ok      $zshrc"
    return
  fi
  echo "append  $zshrc"
  [[ "$DRY_RUN" == 1 ]] && return
  {
    echo
    echo "source \"$ROOT/shell/alias.zsh\""
    grep -qs 'starship init' "$zshrc" ||
      echo 'command -v starship >/dev/null && eval "$(starship init zsh)"'
  } >> "$zshrc"
}

link ai/AGENTS.md "$CLAUDE_HOME/CLAUDE.md"
link_skills
link tmux "$HOME/.config/tmux"
link tmux/tmux.conf "$HOME/.tmux.conf"
link git/ignore "$HOME/.config/git/ignore"
link shell/starship.toml "$HOME/.config/starship.toml"
link vim/vimrc "$HOME/.vimrc"
hook_up_zsh

if [[ "$LINKS_ONLY" == 0 ]]; then
  if ! command -v brew >/dev/null; then
    echo "Homebrew is missing. Install it from https://brew.sh, then re-run." >&2
    exit 1
  fi
  echo "brew    $ROOT/Brewfile"
  run brew bundle --file "$ROOT/Brewfile"
fi

echo "done, $SKIPPED skipped"
