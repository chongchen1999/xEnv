# xEnv — Dev Environment Dotfiles

My personal development environment configuration for macOS (Apple Silicon).

## Stack

| Category | Tool |
|---|---|
| Shell | Zsh + Oh My Zsh + Powerlevel10k |
| Terminal | Ghostty |
| Prompt (alt) | Starship (Catppuccin Mocha) |
| Editor | VSCode |
| Font | Maple Mono NF CN |
| Package Manager | Homebrew |
| Languages | Python, Node.js, Go, Rust, C/C++ |

## Quick Setup (New Mac)

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/xEnv.git ~/projects/xEnv
cd ~/projects/xEnv
bash install.sh
```

After running, complete these manual steps:

1. **Git identity** — edit `~/.gitconfig`, replace `YOUR_NAME` and `YOUR_EMAIL@example.com`
2. **Wallpaper** — edit `~/Library/Application Support/Code/User/settings.json`, replace `YOUR_WALLPAPER_PATH` with an actual image path (or remove the background settings)
3. **Font** — install [Maple Mono NF CN](https://github.com/subframe7536/maple-font/releases) manually
4. Restart terminal

## What's Included

```
shell/          Zsh + bash/profile/tcsh/xonsh init scripts (with conda hooks)
git/            .gitconfig (placeholder identity), global_ignore
vim/            .vimrc
config/
  ghostty/      Terminal emulator config (font, theme, opacity, keybinds)
  starship.toml Starship prompt (Catppuccin Mocha, multi-language)
  btop/         System monitor config
  ranger/       File manager config (rc.conf, commands.py, rifle.conf, scope.sh)
  fish/         Fish shell config (minimal, Zsh is primary)
  karabiner/    Keyboard remapping (Karabiner-Elements)
vscode/
  settings.json Editor settings (GitHub Dark, clangd, background image)
  keybindings.json Custom keybindings
  extensions.txt  Full extension list (installed automatically)
docker/
  config.json   Docker Desktop reference config (NOT symlinked — Docker writes to it)
homebrew/
  Brewfile      All formulae and casks
install.sh      One-shot bootstrap script
```

## What's NOT Included

- SSH keys or SSH server config (machine-specific)
- Conda / NVM / Bun — these are auto-initialized by the shell config after you install them separately
- Claude Code account config (~/.claude.json)
- ~/.git-hooks (work-specific)
- iTerm2 plist (binary, use Ghostty instead)

## Manual Installs (not in Brewfile)

| Tool | Install |
|---|---|
| Maple Mono NF CN font | [GitHub releases](https://github.com/subframe7536/maple-font/releases) |
| Miniconda | [docs.conda.io](https://docs.conda.io/en/latest/miniconda.html) — required, shell configs reference `~/miniconda3` |
| NVM | `curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh \| bash` |
| Bun | `curl -fsSL https://bun.sh/install \| bash` |
| Rust | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` |
| Ghostty | [ghostty.org](https://ghostty.org) |
| Karabiner-Elements | [karabiner-elements.pqrs.org](https://karabiner-elements.pqrs.org) |
