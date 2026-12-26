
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

autoload -Uz compinit
compinit


# ==========================================
# Keybindings
# ==========================================

bindkey -e


# ==========================================
# Aliases and Functions
# ==========================================


# ==========================================
# Integrations
# ==========================================

eval "$(starship init zsh)"
