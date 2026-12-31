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

# history files
export LESSHISTFILE="$XDG_CACHE_HOME/less_history"
export PYTHON_HISTORY="$XDG_DATA_HOME/python/history"

export MANPAGER="less -R --use-color -Dd+r -Du+b" # coloured man pages


fastfetch --disable-linewrap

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

# load modules
zmodload zsh/complist
autoload -Uz compinit 
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"
autoload -U colors && colors

# vicmd ESCAPE timeout
KEYTIMEOUT=1

# Home, End binds
bindkey '\e[1~'   beginning-of-line
bindkey '\e[H'    beginning-of-line
bindkey '\eOH'    beginning-of-line
bindkey '\e[2~'   overwrite-mode
bindkey '\e[3~'   delete-char
bindkey '\e[4~'   end-of-line
bindkey '\e[F'    end-of-line
bindkey '\eOF'    end-of-line

# aliases
alias mirrors='rate-mirrors arch | sudo tee /etc/pacman.d/mirrorlist;rate-mirrors cachyos | sudo tee /etc/pacman.d/cachyos-mirrorlist;'
alias y='yazi'
alias nv='nvim'

## git aliases
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gf='git fetch'
alias gP='git push'
alias gp='git pull'
alias gb='git branch'
alias gm='git merge'
alias gS='git switch'
alias grm='git rm'
alias gl='git log --oneline'
alias gL='git log'
alias gce='git config edit'
alias g='git'
alias lg='lazygit'

## pacman aliases
alias pm='pacman'
## pac update
alias psyu='sudo pacman -Syu'
# pac install
alias pi='sudo pacman -S'
# pac uninstall
alias pu='sudo pacman -Rn'
# pac search repos
alias psr='pacman -Ss'
# pac query
alias pq='pacman -Q'
# pac query grep
alias pacgrep='pacman -Q | grep'
# use fzf to list packages, can be used to find unneeded pkges
alias pkglist='pacman -Qeq | fzf -m --preview "pacman -Qi {}" | xargs -ro sudo pacman -Rns'

## NetworkManager aliases
wgadd() {
    if [ -z "$1" ]; then
        echo "Error: Please provide the path to your .conf file."
        return 1
    fi
    local file_path="$1"
    local profile_name=$(basename "$file_path" .conf)

    sudo nmcli connection import type wireguard file "$file_path" && \
    sudo nmcli connection modify "$profile_name" connection.autoconnect no && \
    echo "Successfully imported '$profile_name'"
}
alias wgdel='sudo nmcli connection delete'
alias nmlist="nmcli connection show"


# yazi stuff
EDITOR='nvim'

function yazi() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	command rm -f -- "$tmp"
}


# source plugins
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
