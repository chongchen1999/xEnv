# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n] confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

if [[ "$TERM" == "xterm-ghostty" ]]; then
  export TERM=xterm-256color
fi

# Path to your Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Set the theme for your prompt
ZSH_THEME="powerlevel10k/powerlevel10k"

# Which plugins would you like to load?
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# Source Oh My Zsh
source $ZSH/oh-my-zsh.sh

# Enable command completion (auto-completion for commands, options, files, etc.)
autoload -Uz compinit
compinit

# Enable case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}' 'l:{a-z}={A-Z}'

# Set up history
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

# History options
setopt inc_append_history    # Append history incrementally
setopt share_history         # Share history across sessions
setopt hist_ignore_dups      # Ignore duplicate entries
setopt hist_ignore_space     # Ignore commands that start with a space
setopt correct               # Automatically correct minor typos in commands

# Key bindings
bindkey "^R" history-incremental-search-backward # Search history with Ctrl+R

# Completion settings
zstyle ':completion:*' list-prompt %SScrolling active: %p%s
zstyle ':completion:*' menu select=1

# Aliases
alias ll='ls -lah'     # Detailed list of files
alias la='ls -A'       # Show all files, including hidden
alias ra='ranger --choosedir=$HOME/.rangerdir; LASTDIR=`cat $HOME/.rangerdir`; cd "$LASTDIR"'

ranger_cd() {
    temp_file="$(mktemp -t "ranger_cd.XXXXXXXXXX")"
    ranger --choosedir="$temp_file" -- "${@:-$PWD}"
    if chosen_dir="$(cat -- "$temp_file")" && [ -n "$chosen_dir" ] && [ "$chosen_dir" != "$PWD" ]; then
        cd -- "$chosen_dir"
    fi
    rm -f -- "$temp_file"
}

# Optional: Uncomment these git aliases if you want them
# alias gs='git status'
# alias gc='git commit'
# alias gco='git checkout'
# alias ga='git add'
# alias gp='git push'

# Optional: Use Neovim instead of Vim if installed
# alias vim='nvim'

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/tourist99/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/tourist99/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/Users/tourist99/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/tourist99/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export PATH="$HOME/.local/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# bun completions
[ -s "/Users/tourist99/.bun/_bun" ] && source "/Users/tourist99/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$BUN_INSTALL/bin:$PATH"
