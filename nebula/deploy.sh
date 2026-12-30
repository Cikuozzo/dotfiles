#!/usr/bin/env bash
# Crea in ~/.config i collegamenti alle configurazioni di questa cartella
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
config="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config"

link() {
    local src="$1" dest="$2" backup

    if [[ ! -e "$src" ]]; then
        echo "Manca $src, salto" >&2
        return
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
}

link "$repo/labwc"  "$config/labwc"
link "$repo/eww"    "$config/eww"
link "$repo/fuzzel" "$config/fuzzel"
link "$repo/mako"   "$config/mako"
link "$repo/foot"   "$config/foot"
link "$repo/swaylock" "$config/swaylock"
link "$repo/gtk-3.0" "$config/gtk-3.0"

mkdir -p "$HOME/.local/share/applications"
for file in "$repo"/applications/*.desktop; do
    link "$file" "$HOME/.local/share/applications/$(basename "$file")"
done
