#!/bin/bash

# Exit early if this shell is not interactive (avoids breaking scp/sftp/scripts)
[[ $- != *i* ]] && return

# Disable TAB completion on an empty prompt (Bash 4+)
shopt -s no_empty_cmd_completion
# Only complete if there is already text on the current line
#bind '"\t": menu-complete'
# Insert a literal tab instead of triggering completion
#bind '"\t": self-insert'

# Update LINES and COLUMNS after each command, if necessary.
shopt -s checkwinsize

# Perform pathname expansion (globbing) case-insensitively
shopt -s nocaseglob

# Expand directory names during completion instead of leaving variables/globs raw
shopt -s direxpand

# Allow hostname completion after '@' in relevant contexts
shopt -s hostcomplete

# Append to history instead of overwriting it across sessions
shopt -s histappend

# Append to the history file, don't overwrite it
shopt -s histappend

# History control settings
HISTCONTROL=erasedups # ignoreboth
HISTSIZE=5000
HISTFILESIZE=5000

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
  PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
  PATH="$HOME/.local/bin:$PATH"
fi

if [ -f "/etc/bash_completion" ]; then
  source /etc/bash_completion
fi

# Some scripts may rely on updated PATH
if [ -d ~/.bash.d ]; then
  for f in ~/.bash.d/*.sh; do
    if [ -r $f ]; then
      source "$f"
    fi
  done
  unset f
fi

if [ -f ~/.bash_aliases ]; then
  source ~/.bash_aliases
fi

TTY_COUNTER=$(ps a | awk '{print $2}' | grep -vi -e "tty*" -e "?" | uniq | wc -l);
# shellcheck disable=SC2086
if [ $TTY_COUNTER -eq 1 ]; then
  if command -v "fastfetch" >/dev/null; then
    fastfetch
  elif command -v "neofetch" >/dev/null; then
    neofetch
  elif command -v "wslfetch" >/dev/null; then
    wslfetch
  fi
fi
