#
# ~/.bashrc
#
# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Set up for starship
eval "$(starship init bash)"
# Set up fzf key bindings and fuzzy completion
eval "$(fzf --bash)"

alias suspend="systemctl suspend"
alias hibernate="systemctl hibernate"
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fixbat="sudo rtcwake -m freeze -s 1"
#PS1='[\u@\h \W]\$ '

if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

load-yubikey() {
    ssh-add -e /usr/lib/libfido2.so
    ssh-add -K
}
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
export PATH="$HOME/.local/bin:$PATH"
export HISTCONTROL=ignoreboth:erasedups
shopt -s histappend
export HISTSIZE=-1
export HISTFILESIZE=-1
export EDITOR="vim"
export VISUAL="vim"
