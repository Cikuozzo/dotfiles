#!/usr/bin/env bash
set -euo pipefail

# Directory sorgente del flake (risolve automaticamente il percorso dello script)
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Associazione: "file_nel_repo:percorso_destinazione"
LINKS=(
  "configuration.nix:/etc/nixos/configuration.nix"
  "flake.nix:/etc/nixos/flake.nix"
  "flake.lock:/etc/nixos/flake.lock"
  # Esempio per home.nix se lo vuoi linkare anche altrove:
  # "home.nix:/home/rocco/.config/home-manager/home.nix"
)

link_item() {
  local src_rel="$1"
  local dst="$2"
  local src="$SCRIPT_DIR/$src_rel"
  local dst_dir
  dst_dir="$(dirname -- "$dst")"

  if [[ ! -e "$src" && ! -L "$src" ]]; then
    echo "[SKIP] Sorgente mancante: $src"
    return 0
  fi

  sudo mkdir -p -- "$dst_dir"

  # Se esiste già un file o una directory reale (non un symlink), fa un backup
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    local backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
    echo "[BACKUP] $dst -> $backup"
    sudo mv -- "$dst" "$backup"
  fi

  sudo ln -sfn -- "$src" "$dst"
  echo "[OK] $dst -> $src"
}

for entry in "${LINKS[@]}"; do
  src_rel="${entry%%:*}"
  dst="${entry#*:}"
  link_item "$src_rel" "$dst"
done
