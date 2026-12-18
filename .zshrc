# Set up the prompt

#export MANPAGER="sh -c 'bat -l man -p'"
#MANROFFOPT="-c"
# source antidote
#source ${ZDOTDIR:-~}/.antidote/antidote.zsh

# initialize plugins statically with ${ZDOTDIR:-~}/.zsh_plugins.txt
#antidote load

autoload -Uz promptinit

# source ~/.functions
#prompt adam1

setopt hist_ignore_dups share_history
setopt append_history
setopt inc_append_history
setopt hist_find_no_dups

setopt complete_in_word
setopt always_to_end

setopt prompt_subst
setopt list_packed

# Use emacs keybindings even if our EDITOR is set to vi
#bindkey -e

# Keep 10000 lines of history within the shell and save it to ~/.zsh_history:
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

[[ -f ~/repos/why3/share/zsh/_why3 ]] && fpath=(~/repos/why3/share/zsh $fpath)

# Use one completion cache, checking for changes at least once a day.
() {
    setopt localoptions extendedglob
    autoload -Uz compinit
    local zsh_completion_dump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-$ZSH_VERSION"
    mkdir -p -- "${zsh_completion_dump:h}"
    if [[ ! -f "$zsh_completion_dump" || -n "$zsh_completion_dump"(#qN.mh+24) ]]; then
        compinit -d "$zsh_completion_dump"
    else
        compinit -C -d "$zsh_completion_dump"
    fi
}

alias build-nix='nh os build'
alias test-nix='nh os test'
alias rebuild-nix='nh os switch'
alias cd=z
alias ls='eza --hyperlink' 
alias ll='ls -l'
alias get-win-name="xprop | grep 'WM_CLASS(STRING)' | cut -d '\"' -f2"
alias get-win-title="xprop | grep 'WM_NAME(STRING)' | cut -d '\"' -f2"
alias get-win-class="xprop | grep 'WM_CLASS(STRING)' | cut -d '\"' -f4"
alias icat="kitty +kitten icat --transfer-mode=stream"
alias prename="perl-rename"
alias wget='wget --hsts-file="${XDG_DATA_HOME:-$HOME/.local/share}/wget-hsts"'
alias cbcopy="xclip -sel clip"

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

[[ -a "/etc/zsh_command_not_found" ]] && . /etc/zsh_command_not_found


fb() {
    buku -p -f 5 | fzf --multi | cut -f 1 | xargs -I {}  buku --nostdin -o {}
}

dl-music() {
    # create a temporary directory and download the music there
    dir=$(mktemp -d)
    yt-dlp --add-metadata -x --audio-quality 0 -o  "$dir/%(title)s.%(ext)s" $1 2>&1 
    beet import $dir
}

display-colors() {

    for i in {0..255} ; do
        printf "\x1b[38;5;${i}mcolour${i}\n"
    done

}

unwrap () {

    if [[ ! -d $1 ]]; then
        echo "Usage: unwrap <directory>"
        return 1
    fi
    mv $1 $1/..
    rmdir $1

}

[[ -r "$HOME/.config/zsh/home-manager-init.zsh" ]] && source "$HOME/.config/zsh/home-manager-init.zsh"

# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
[[ ! -r '/home/alexj/.opam/opam-init/init.zsh' ]] || source '/home/alexj/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null
# END opam configuration
[ -n "$EAT_SHELL_INTEGRATION_DIR" ] && \
  source "$EAT_SHELL_INTEGRATION_DIR/zsh"
