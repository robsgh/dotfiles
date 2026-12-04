#!/usr/bin/env bash
set -e

function link_maybe_backup() {
  local config="$(realpath ./$1)"
  local filename="$2"

  if [[ -L "$filename" ]]; then
    echo "$filename is already symlinked, skipping"
    return
  fi

  if [[ -e "$filename" ]]; then
    echo "$filename already exists, but is not symlinked. Moving to $filename.bak"
    mv "$filename" "$filename.bak"
  fi

  ln -sv "$config" "$filename"
}

function link_bin_scripts() {
  mkdir -p ~/.local/bin

  for script in ./bin/*; do
    [[ -f "$script" ]] || continue
    link_maybe_backup "bin/$(basename "$script")" ~/.local/bin/"$(basename "$script")"
  done
}


link_maybe_backup nvim ~/.config/nvim
link_maybe_backup ghostty ~/.config/ghostty
link_maybe_backup bashrc ~/.bashrc
link_maybe_backup tmux ~/.config/tmux
link_maybe_backup noctalia ~/.config/noctalia
link_maybe_backup hypr ~/.config/hypr
#link_maybe_backup uwsm ~/.config/uwsm
link_bin_scripts
