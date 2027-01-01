# Minimal Zsh Prompt
# Optional alternative profile for Kali-Style-ZSH.
# This file is intended to be copied to ~/.zshrc after making a backup.

# --------------------------------------------------
# USER SETTINGS — edit these values to customize it
# --------------------------------------------------

# Text shown when you are in your home directory.
# Examples: 'matin', 'JARVICE', or '%n@%m' (username@hostname).
ZSH_PROMPT_LABEL='%n@%m'

# Prompt colors: black, red, green, yellow, blue, magenta, cyan, white,
# or a 256-color number such as 39 or 46.
ZSH_PATH_COLOR=blue
ZSH_ARROW_COLOR=green

# Path shown outside HOME: 'short' gives ~/folder; 'full' gives /home/user/folder.
ZSH_PATH_MODE=short

# Autosuggestions: 0 = off, 1 = on (requires zsh-autosuggestions to be installed).
ZSH_AUTOSUGGEST_ENABLED=0
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# --------------------------------------------------
# HISTORY
# --------------------------------------------------

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_SAVE_NO_DUPS

# --------------------------------------------------
# DYNAMIC PROMPT
# --------------------------------------------------

_minimal_zsh_update_prompt() {
    local prompt_text

    if [[ "$PWD" == "$HOME" ]]; then
        prompt_text="$ZSH_PROMPT_LABEL"
    elif [[ "$ZSH_PATH_MODE" == "full" ]]; then
        prompt_text='%/'
    else
        prompt_text='%~'
    fi

    PROMPT="%B%F{${ZSH_PATH_COLOR}}${prompt_text}%f%b %B%F{${ZSH_ARROW_COLOR}}>%f%b "
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _minimal_zsh_update_prompt
_minimal_zsh_update_prompt

# --------------------------------------------------
# OPTIONAL AUTOSUGGESTIONS
# --------------------------------------------------

if [[ "$ZSH_AUTOSUGGEST_ENABLED" == "1" ]]; then
    if [[ -r /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
        source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    elif [[ -r "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
        source "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
    fi
fi
