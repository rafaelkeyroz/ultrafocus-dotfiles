#!/usr/bin/env bash
set -euo pipefail

# Ultrafocus — restauracao segura dos dotfiles
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$HOME/.config"
BIN="$HOME/.local/bin"
BACKUPS="$HOME/Backups/Hyprland"

if [[ ! -f "$ROOT/hypr/hyprland.lua" || ! -f "$ROOT/waybar/config.jsonc" ]]; then
    echo "Erro: execute o script dentro do repositorio Ultrafocus."
    exit 1
fi

echo "Ultrafocus | Restauracao de dotfiles"
echo "Origem: $ROOT"
echo "Destino: $CONFIG"
echo "Backups: $BACKUPS"
echo
echo "ATENCAO: o Hyprland usa os monitores eDP-1 e HDMI-A-2 neste rice."
echo "Revise os nomes das saidas antes de usar em outro computador."
echo "Este script nao instala programas nem reinicia o Hyprland ou o GNOME."
read -r -p "Aplicar as configuracoes? [s/N] " answer
[[ "$answer" =~ ^[sS]$ ]] || { echo "Cancelado."; exit 0; }

stamp="$(date +%Y%m%d-%H%M%S)"
backup="$BACKUPS/restore-$stamp"
mkdir -p "$backup" "$CONFIG" "$BIN"

for name in hypr waybar kitty wofi fastfetch; do
    src="$ROOT/$name"
    dst="$CONFIG/$name"
    if [[ -e "$dst" ]]; then
        mkdir -p "$backup/$name"
        cp -a "$dst/." "$backup/$name/"
    fi
    mkdir -p "$dst"
    cp -a "$src/." "$dst/"
    echo "Restaurado: $name"
done

for src in "$ROOT"/scripts/ultrafocus-*; do
    [[ -f "$src" ]] || continue
    name="$(basename "$src")"
    if [[ -e "$BIN/$name" ]]; then
        mkdir -p "$backup/scripts"
        cp -a "$BIN/$name" "$backup/scripts/$name"
    fi
    install -m 755 "$src" "$BIN/$name"
    echo "Restaurado: scripts/$name"
done

# Converte os caminhos da Waybar ao HOME da maquina atual.
python3 - "$CONFIG/waybar/config.jsonc" "$HOME" <<'PY'
import json
from pathlib import Path
import sys
path = Path(sys.argv[1])
home = sys.argv[2]
c = json.loads(path.read_text())
c["custom/data"]["exec"] = f"python3 {home}/.config/waybar/data-pt.py"
c["pulseaudio"]["on-click"] = f"{home}/.local/bin/ultrafocus-volume"
path.write_text(json.dumps(c, ensure_ascii=False, indent=2) + "\n")
PY

mkdir -p "$HOME/Imagens/Wallpapers"

echo
echo "Dependencias que precisam estar instaladas:"
missing=()
for cmd in Hyprland waybar kitty wofi thunar fastfetch swaybg yad wpctl nmtui blueman-manager; do
    command -v "$cmd" >/dev/null 2>&1 || missing+=("$cmd")
done
if (( ${#missing[@]} )); then
    printf 'Ausentes: %s\n' "${missing[*]}"
else
    echo "Todos os comandos verificados foram encontrados."
fi

echo
echo "Configuracoes restauradas. Backup: $backup"
echo "Wallpapers, temas GTK, fontes e programas devem ser instalados separadamente."
echo "Revise as saidas do monitor antes de iniciar o Hyprland."
