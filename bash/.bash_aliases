#!/bin/bash

### Basics
alias h='history'
alias hu='history -a;history -n'
alias hl='history | tail -n 30'

### File listing
alias l='ls -la'

if [ -x /usr/bin/dircolors ]; then
	if [ -r ~/.dircolors ]; then
		eval "$(dircolors -b ~/.dircolors)"
	else
		eval "$(dircolors -b)"
	fi
	alias l='ls --color=auto'
	alias ls='ls --color=auto'

	alias grep='grep --color=auto'
	alias fgrep='fgrep --color=auto'
	alias egrep='egrep --color=auto'
fi

if command -v "tree" >/dev/null; then
	alias ftree='tree -I .git -f'
	alias dtree='tree -I .git -d'
	alias rtree='tree -I .git -a'
fi

if command -v "eza" >/dev/null; then
	alias l="eza -l --icons --git -a"
	alias ltd='eza --tree --only-dirs'
	alias lt="eza --tree --level=2 --long --icons --git"
	alias ltt="eza --tree --level=3 --long --icons --git"
	alias ltree="eza --tree --level=t  --icons --git"
fi

### Clipboard
if ! command -v "pbcopy" >/dev/null; then
	if command -v "xclip" >/dev/null; then
		alias pbcopy="xclip -selection clipboard"
		alias pbpaste="xclip -selection clipboard -o"
	else
		alias pbcopy="xsel --clipboard --input"
		alias pbpaste="xsel --clipboard --output"
	fi
fi

### File finding and navigating (see .bash.d/zoxide.sh)
cx() { cd "$@" && l; }
fcd() { cd "$(find . -type d -not -path '*/.git/*' | fzf)" && l; }
f() { find . -type f -not -path '*/.*' | fzf | pbcopy; }
fv() { nvim "$(find . -type f -not -path '*/.git/*' | fzf)"; }

### File managers
alias mc='mc --nosubshell'
if command -v "gio" >/dev/null; then
	alias fm='gio open'
fi

### Miscellaneous
if command -v "batcat" >/dev/null && ! command -v "bat" >/dev/null; then
	alias bat=batcat
fi

alias sun='curl wttr.in/Janowice+Wielkie'
