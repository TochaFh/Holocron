
# ==========================================
# Environment
# ==========================================


# ==========================================
# History
# ==========================================

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS


# ==========================================
# Completion
# ==========================================

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

autoload -Uz compinit
compinit


# ==========================================
# Keybindings
# ==========================================

bindkey -e


# ==========================================
# Aliases and Functions
# ==========================================

alias zshrc='mousepad ~/.zshrc'
alias load-zshrc='source ~/.zshrc'

alias holo='cd ~/Holocron'
alias holo-readme='mousepad ~/Holocron/README.md'

alias cfg-sway='mousepad ~/.config/sway/config'

alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gc='git commit'
alias gcm='git commit -m'

# ==========================================
# Integrations
# ==========================================

eval "$(starship init zsh)"

# Autosuggestions
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Zoxide
eval "$(zoxide init zsh)"

# Syntax highlighting
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
