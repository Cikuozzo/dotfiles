#!/usr/bin/env bash
# Crea in ~/.config i collegamenti alle configurazioni di questa cartella
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
config="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config"

for name in labwc sfwbar; do
    src="$repo/$name"
    dest="$config/$name"

    if [[ ! -d "$src" ]]; then
        echo "Manca $src, salto" >&2
        continue
    fi

    if [[ -L "$dest" ]]; then
        rm "$dest"                      # vecchio collegamento
    elif [[ -e "$dest" ]]; then
        backup="$dest.bak-$(date +%Y%m%d-%H%M%S)"
        mv "$dest" "$backup"            # non cancella nulla
        echo "Salvato $dest in $backup"
    fi

    ln -s "$src" "$dest"
    echo "$dest -> $src"
done
