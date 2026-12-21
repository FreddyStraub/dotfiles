#!/usr/bin/env bash
# Apply only OmniWM; leave all other dotfiles and existing installs alone.
set -euo pipefail

repo="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
source_dir="$repo/omniwm"
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
target="$config_home/omniwm"

if [[ ! -f "$source_dir/settings.luau" || ! -f "$source_dir/init.luau" ]]; then
    printf 'OmniWM config is missing from %s\n' "$source_dir" >&2
    exit 1
fi

if [[ -L "$target" && -d "$target" ]] && [[ "$(cd -- "$target" && pwd -P)" == "$(cd -- "$source_dir" && pwd -P)" ]]; then
    printf 'OmniWM config is already linked: %s\n' "$target"
    exit 0
fi

if [[ -e "$target" || -L "$target" ]]; then
    printf 'Keeping the existing OmniWM config at %s. Back it up and move it aside before applying this repo.\n' "$target" >&2
    exit 1
fi

mkdir -p -- "$config_home"
ln -s -- "$source_dir" "$target"
printf 'Linked OmniWM config: %s\n' "$target"
