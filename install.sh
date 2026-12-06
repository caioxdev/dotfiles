#!/usr/bin/env bash
set -euo pipefail

D="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FONT_URL="https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip"
FISHER_URL="https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish"

step() { printf '\n>> %s\n' "$1"; }

if [ "$EUID" -eq 0 ]; then
    echo "Não rode como root."
    exit 1
fi

step "Pacotes"
sudo dnf install -y git curl unzip fish eza bat fd-find ripgrep fzf zoxide

step "Starship (COPR)"
if ! command -v starship >/dev/null; then
    sudo dnf copr enable -y atim/starship
    sudo dnf install -y starship
fi

step "Ghostty (COPR)"
if ! command -v ghostty >/dev/null; then
    sudo dnf copr enable -y pgdev/ghostty
    sudo dnf install -y ghostty
fi

step "Fonte JetBrainsMono Nerd Font"
if ! fc-list : family | grep -i "JetBrainsMono Nerd Font" >/dev/null; then
    tmp="$(mktemp -d)"
    curl -fL "$FONT_URL" -o "$tmp/font.zip"
    mkdir -p ~/.local/share/fonts/JetBrainsMono
    unzip -oq "$tmp/font.zip" -d ~/.local/share/fonts/JetBrainsMono
    rm -rf "$tmp"
    fc-cache -f
fi

step "Symlinks"
mkdir -p ~/.config
link() {
    local src="$1" dst="$2"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        mv "$dst" "$dst.bak"
        echo "backup: $dst.bak"
    fi
    ln -sfn "$src" "$dst"
    echo "$dst -> $src"
}
link "$D/fish"                   ~/.config/fish
link "$D/ghostty"                ~/.config/ghostty
link "$D/starship/starship.toml" ~/.config/starship.toml

step "Fisher e plugins"
fish -c "curl -sL $FISHER_URL | source; and fisher update"

step "Fish como shell padrão"
if [ "$(getent passwd "$USER" | cut -d: -f7)" != "/usr/bin/fish" ]; then
    sudo chsh -s /usr/bin/fish "$USER"
fi

echo
echo "Pronto. Faça logout e login."
