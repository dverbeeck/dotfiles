#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FORCE=0
[[ "${1:-}" == "--force" ]] && FORCE=1

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" || -L "$dest" ]]; then
    if [[ $FORCE -eq 1 ]]; then
      rm -rf "$dest"
    else
      echo "skip  $dest (exists, pass --force to replace)"
      return
    fi
  fi
  ln -s "$src" "$dest"
  echo "link  $dest -> $src"
}

# Add mappings here as you grow the tree:
# link "$ROOT/zsh/.zshrc" "$HOME/.zshrc"
# link "$ROOT/git/.gitconfig" "$HOME/.gitconfig"

echo "Nothing to link yet. Drop configs into this repo, then add link lines above."
echo "Repo: $ROOT"
