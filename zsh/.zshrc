# env vars
export EDITOR="nvim"
export TERM="kitty"
export TERMINAL="kitty"
export MUSPLAYER="rmpc"
export BROWSER="zen-browser"

export DISPLAY=:0

# follow XDG base dir specification
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"

# force problem programs to use XDG compliant dirs
export AZURE_CONFIG_DIR=$XDG_DATA_HOME/azure
export DOCKER_CONFIG="$XDG_CONFIG_HOME"/docker
export MACHINE_STORAGE_PATH="$XDG_DATA_HOME"/docker-machine

# history files
export LESSHISTFILE="$XDG_CACHE_HOME/less_history"
export PYTHON_HISTORY="$XDG_DATA_HOME/python/history"

export MANPAGER="less -R --use-color -Dd+r -Du+b" # coloured man pages

fastfetch --disable-linewrap

# load modules
zmodload zsh/complist
autoload -Uz compinit && compinit -d "$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"
autoload -U colors && colors

# powerlevel10k stuff
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
	source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f "${ZDOTDIR:-$HOME}/p10k.zsh" ]] || source "${ZDOTDIR:-$HOME}/p10k.zsh"

bindkey "^[[3~" delete-char
SAVEHIST=250
setopt HIST_IGNORE_DUPS

# Use XDG dirs for completion and history files
[ -d "$XDG_STATE_HOME"/zsh ] || mkdir -p "$XDG_STATE_HOME"/zsh
HISTFILE="$XDG_STATE_HOME"/zsh/history
[ -d "$XDG_CACHE_HOME"/zsh ] || mkdir -p "$XDG_CACHE_HOME"/zsh
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME"/zsh/zcompcache
zstyle :compinstall filename "$XDG_CONFIG_HOME/zsh/.zshrc"

# cmp opts
bindkey '^[[Z' reverse-menu-complete
zstyle ':completion:*' menu select       # tab opens cmp menu
zstyle ':completion:*' special-dirs true # force . and .. to show in cmp menu
_comp_options+=(globdots)
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} ma=0\;33 # colorize cmp menu
# setopt auto_menu menu_complete # autocmp first menu match
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' # case insensitive matching

# general opts
setopt autocd # type a dir to cd

# vicmd ESCAPE timeout
KEYTIMEOUT=1

# source aliases
source "$ZDOTDIR/aliases"

source <(fzf --zsh) # allow for fzf history widget

# Home, End binds
bindkey '\e[1~' beginning-of-line
bindkey '\e[H' beginning-of-line
bindkey '\eOH' beginning-of-line
bindkey '\e[2~' overwrite-mode
bindkey '\e[3~' delete-char
bindkey '\e[4~' end-of-line
bindkey '\e[F' end-of-line
bindkey '\eOF' end-of-line

# jump around binds
bindkey "" clear-screen
bindkey "" beginning-of-line
bindkey "" end-of-line
bindkey "" backward-word
bindkey "" forward-word
bindkey "" backward-kill-word
bindkey '' fzf-history-widget

## set insert mode cursor
function zle-keymap-select {
	[[ $KEYMAP == vicmd ]] && print -rn -- $'\e[2 q' || print -rn -- $'\e[6 q'
}
zle -N zle-keymap-select

function zle-line-init {
	print -rn -- $'\e[6 q'
}
zle -N zle-line-init

# source plugins
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
