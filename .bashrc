# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
#[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# A fixed Zsh-style prompt. Conda adds its own environment label.
PS1='${debian_chroot:+($debian_chroot)}'
if [[ $TERM && $TERM != dumb ]]; then
    PS1+='\[\e[1;34m\][\[\e[37m\]\u\[\e[31m\]@\[\e[37m\]\h\[\e[34m\]] \[\e[01;32m\]➜ \[\e[36m\]\W\[\e[0m\] '
else
    PS1+='[\u@\h] ➜ \W '
fi
case $TERM in
    xterm*|rxvt*) PS1='\[\e]0;\u@\h: \w\a\]'$PS1 ;;
esac

# Readline runs this only on Enter. Never evaluate text to discover a path.
__yanis_path_enter() {
    local p=$READLINE_LINE first
    [[ -n $p && $p != *$'\n'* ]] || return 0
    p=${p#"${p%%[![:space:]]*}"}
    p=${p%"${p##*[![:space:]]}"}
    [[ -n $p ]] || return 0
    first=${p%%[[:space:]]*}
    if [[ $first != */* ]] && type -t -- "$first" &>/dev/null; then
        return 0
    fi
    case $p in
        \'*\') p=${p:1:-1} ;;
        *)
            if [[ $p == \"*\" ]]; then p=${p:1:-1}; fi
            case $p in
                '~'|'$HOME'|'${HOME}') p=$HOME ;;
                '~/'*|'$HOME/'*|'${HOME}/'*) p="$HOME/${p#*/}" ;;
            esac
            p=${p//\\ / }
            ;;
    esac
    if [[ -f $p ]]; then
        [[ $p == */* && -x $p ]] && return 0
        if [[ $p == */* ]]; then p=${p%/*}; p=${p:-/}; else p=.; fi
    fi
    [[ -d $p ]] || return 0
    [[ $p == /* || $p == . || $p == .. || $p == ./* || $p == ../* ]] || p="./$p"
    printf -v READLINE_LINE 'cd -- %q' "$p"
    READLINE_POINT=${#READLINE_LINE}
}

if [[ -t 0 ]] && [[ -o emacs || -o vi ]]; then
    for __map in emacs-standard vi-insert vi-command; do
        bind -m "$__map" -x '"\C-x\C-]":__yanis_path_enter'
        bind -m "$__map" '"\C-x\C-^":accept-line'
        bind -m "$__map" '"\C-m":"\C-x\C-]\C-x\C-^"'
    done
    unset __map
fi
# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    #alias grep='grep --color=auto'
    #alias fgrep='fgrep --color=auto'
    #alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
#alias ll='ls -l'
#alias la='ls -A'
#alias l='ls -CF'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

PATH=$PATH:~/.local/bin/
alias l="ls -lh --color"
export XDG_SESSION_TYPE=X11

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/yanis/miniforge3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/yanis/miniforge3/etc/profile.d/conda.sh" ]; then
        . "/home/yanis/miniforge3/etc/profile.d/conda.sh"
    else
        export PATH="/home/yanis/miniforge3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

alias vi="nvim"
alias m="make"
alias tf="tail -f"
alias rf="readlink -f"

# Vi editing with the same cursor shapes as Zsh.
if [[ -t 0 && ( -o emacs || -o vi ) ]]; then
    export VISUAL=nvim
    set -o vi
    # Keep visual operations in Readline so p and undo use its native buffers.
    __yanis_visual_end() {
        [[ -v __yanis_anchor ]] || return 0
        unset __yanis_anchor
        bind -m vi-command '"y":vi-yank-to'
        bind -m vi-command '"d":vi-delete-to'
        bind -m vi-command '"c":vi-change-to'
        bind -m vi-command '"x":vi-delete'
        bind -m vi-command '"i":vi-insertion-mode'
        bind -m vi-command '"a":vi-append-mode'
    }
    __yanis_visual_start() {
        if [[ -v __yanis_anchor ]]; then
            __yanis_visual_end
            return
        fi
        __yanis_anchor=$READLINE_POINT
        READLINE_MARK=$READLINE_POINT
        bind -m vi-command '"y":"\C-xy"'
        bind -m vi-command '"d":"\C-xd"'
        bind -m vi-command '"x":"\C-xd"'
        bind -m vi-command '"c":"\C-xdi"'
        bind -m vi-command '"i":"\C-xqi"'
        bind -m vi-command '"a":"\C-xqa"'
    }
    __yanis_visual_line() {
        [[ -v __yanis_anchor ]] || __yanis_visual_start
        __yanis_anchor=0
        READLINE_MARK=0
        READLINE_POINT=$(( ${#READLINE_LINE} > 0 ? ${#READLINE_LINE} - 1 : 0 ))
    }
    __yanis_visual_swap() {
        [[ -v __yanis_anchor ]] || return 0
        local old=$__yanis_anchor
        __yanis_anchor=$READLINE_POINT
        READLINE_MARK=$READLINE_POINT
        READLINE_POINT=$old
    }
    __yanis_visual_range() {
        [[ -v __yanis_anchor ]] || return 0
        local a=$__yanis_anchor b=$READLINE_POINT
        READLINE_POINT=$((a < b ? a : b))
        READLINE_MARK=$(((a > b ? a : b) + 1))
        __yanis_visual_end
    }
    bind -m vi-command -x '"v":__yanis_visual_start'
    bind -m vi-command -x '"\C-xr":__yanis_visual_range'
    bind -m vi-command -x '"\C-xq":__yanis_visual_end'
    bind -m vi-command '"\e":"\C-xq"'
    bind -m vi-command -x '"V":__yanis_visual_line'
    bind -m vi-command -x '"o":__yanis_visual_swap'
    PROMPT_COMMAND+=(__yanis_visual_end)
    bind -m vi-command '"\C-xy":"\C-xr\C-xY"'
    bind -m vi-command '"\C-xY":copy-region-as-kill'
    bind -m vi-command '"\C-xd":"\C-xr\C-xD"'
    bind -m vi-command '"\C-xD":kill-region'
    bind 'set keyseq-timeout 100'
    if [[ $TERM && $TERM != dumb ]]; then
        bind 'set show-mode-in-prompt on'
        bind 'set vi-ins-mode-string \1\e[5 q\2'
        bind 'set vi-cmd-mode-string \1\e[1 q\2'
    fi
    if command -v fzf >/dev/null; then
        for __keys in /usr/share/fzf/key-bindings.bash /usr/share/doc/fzf/examples/key-bindings.bash; do
            [[ -r $__keys ]] || continue
            # The stock Alt-C macro relies on the default Ctrl-K and Ctrl-E.
            FZF_ALT_C_COMMAND='' source "$__keys"
            break
        done
        unset __keys
    fi

    # Preserve any unfinished input when opening the directory picker.
    __yanis_pick_dir() {
        __saved_input=$READLINE_LINE
        __saved_point=$READLINE_POINT
        READLINE_LINE=
        READLINE_POINT=0
        local dir
        if command -v zoxide >/dev/null; then
            dir=$(zoxide query -i) || return 0
        else
            dir=$(fzf --walker=dir,follow,hidden --scheme=path --reverse +m) || return 0
        fi
        if [[ -d $dir ]]; then
            printf -v READLINE_LINE 'builtin cd -- %q' "$dir"
        fi
    }
    __yanis_restore_input() {
        READLINE_LINE=$__saved_input
        READLINE_POINT=$__saved_point
        unset __saved_input __saved_point
    }

    for __map in emacs-standard vi-insert vi-command; do
        bind -m "$__map" '"\C-l":clear-screen'
        bind -m "$__map" '"\C-k":history-search-backward'
        bind -m "$__map" '"\C-p":history-search-backward'
        bind -m "$__map" '"\C-j":history-search-forward'
        bind -m "$__map" '"\C-n":history-search-forward'
        bind -m "$__map" '"\C-e":edit-and-execute-command'
        bind -m "$__map" '"\e[P":delete-char'
        if command -v fzf >/dev/null || command -v zoxide >/dev/null; then
            bind -m "$__map" -x '"\C-xg":__yanis_pick_dir'
            bind -m "$__map" -x '"\C-xG":__yanis_restore_input'
            bind -m "$__map" '"\ec":"\C-xg\C-x\C-^\C-xG"'
            bind -m "$__map" '"\C-f":"\C-xg\C-x\C-^\C-xG"'
            bind -m "$__map" '"\C-z":"\C-xg\C-x\C-^\C-xG"'
        fi
        if command -v ranger >/dev/null; then
            bind -m "$__map" -x '"\C-o":ranger'
        fi
        if command -v ncdu >/dev/null; then
            stty stop undef
            bind -m "$__map" -x '"\C-s":ncdu'
        fi
    done
    unset __map
fi
