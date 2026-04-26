#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DRY_RUN=false

if [[ "$1" == "--dry-run" ]]; then
    DRY_RUN=true
    echo "[dry-run] No changes will be made."
fi

run() {
    if $DRY_RUN; then
        echo "[dry-run] $*"
    else
        eval "$@"
    fi
}

link() {
    local src="$1"
    local dst="$2"
    run "mkdir -p \"$(dirname "$dst")\""
    run "ln -sf \"$src\" \"$dst\""
    echo "  linked: $dst -> $src"
}

echo ""
echo "=== Step 1: Homebrew ==="
if ! command -v brew &>/dev/null; then
    echo "Installing Homebrew..."
    run '/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
    run 'eval "$(/opt/homebrew/bin/brew shellenv)"'
else
    echo "Homebrew already installed."
fi

echo ""
echo "=== Step 2: brew bundle ==="
run "brew bundle --file=\"$DOTFILES_DIR/homebrew/Brewfile\""

echo ""
echo "=== Step 3: Oh My Zsh ==="
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing Oh My Zsh..."
    run 'sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended'
else
    echo "Oh My Zsh already installed."
fi

echo ""
echo "=== Step 4: Powerlevel10k theme ==="
P10K_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [ ! -d "$P10K_DIR" ]; then
    echo "Installing Powerlevel10k..."
    run "git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \"$P10K_DIR\""
else
    echo "Powerlevel10k already installed."
fi

echo ""
echo "=== Step 5: Symlink config files ==="

link "$DOTFILES_DIR/shell/.zshrc"        "$HOME/.zshrc"
link "$DOTFILES_DIR/shell/.zshenv"       "$HOME/.zshenv"
link "$DOTFILES_DIR/shell/.zprofile"     "$HOME/.zprofile"
link "$DOTFILES_DIR/shell/.p10k.zsh"     "$HOME/.p10k.zsh"
link "$DOTFILES_DIR/shell/.bash_profile" "$HOME/.bash_profile"
link "$DOTFILES_DIR/shell/.profile"      "$HOME/.profile"
link "$DOTFILES_DIR/shell/.tcshrc"       "$HOME/.tcshrc"
link "$DOTFILES_DIR/shell/.xonshrc"      "$HOME/.xonshrc"
link "$DOTFILES_DIR/git/.gitconfig"      "$HOME/.gitconfig"
link "$DOTFILES_DIR/git/global_ignore"   "$HOME/.config/git/ignore"
link "$DOTFILES_DIR/vim/.vimrc"          "$HOME/.vimrc"
link "$DOTFILES_DIR/config/ghostty/config"          "$HOME/.config/ghostty/config"
link "$DOTFILES_DIR/config/starship.toml"            "$HOME/.config/starship.toml"
link "$DOTFILES_DIR/config/btop/btop.conf"           "$HOME/.config/btop/btop.conf"
link "$DOTFILES_DIR/config/karabiner/karabiner.json" "$HOME/.config/karabiner/karabiner.json"
link "$DOTFILES_DIR/config/fish/config.fish"         "$HOME/.config/fish/config.fish"
link "$DOTFILES_DIR/config/ranger/rc.conf"      "$HOME/.config/ranger/rc.conf"
link "$DOTFILES_DIR/config/ranger/commands.py"  "$HOME/.config/ranger/commands.py"
link "$DOTFILES_DIR/config/ranger/rifle.conf"   "$HOME/.config/ranger/rifle.conf"
link "$DOTFILES_DIR/config/ranger/scope.sh"     "$HOME/.config/ranger/scope.sh"

VSCODE_USER="$HOME/Library/Application Support/Code/User"
link "$DOTFILES_DIR/vscode/settings.json"    "$VSCODE_USER/settings.json"
link "$DOTFILES_DIR/vscode/keybindings.json" "$VSCODE_USER/keybindings.json"

echo ""
echo "=== Step 6: VSCode extensions ==="
if command -v code &>/dev/null; then
    while IFS= read -r ext; do
        [[ -z "$ext" || "$ext" == \#* ]] && continue
        run "code --install-extension \"$ext\" --force"
    done < "$DOTFILES_DIR/vscode/extensions.txt"
else
    echo "VSCode 'code' CLI not found — install extensions manually from vscode/extensions.txt"
fi

echo ""
echo "=== Step 7: git-lfs ==="
run "git lfs install"

echo ""
echo "=============================="
echo "Installation complete!"
echo ""
echo "ACTION REQUIRED:"
echo "  1. Edit ~/.gitconfig and replace YOUR_NAME / YOUR_EMAIL@example.com"
echo "  2. Edit ~/Library/Application Support/Code/User/settings.json"
echo "     and replace YOUR_WALLPAPER_PATH with an actual image path (or remove those lines)"
echo "  3. Install Maple Mono NF CN font from:"
echo "     https://github.com/subframe7536/maple-font/releases"
echo "  4. Restart your terminal."
echo "=============================="
