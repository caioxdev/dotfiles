#!/usr/bin/env bash
set -e
D="$HOME/dotfiles"
mkdir -p ~/.config

ln -sfn "$D/fish"                   ~/.config/fish
ln -sfn "$D/ghostty"                ~/.config/ghostty
ln -sfn "$D/starship/starship.toml" ~/.config/starship.toml
