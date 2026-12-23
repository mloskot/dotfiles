#!/bin/bash
#echo "Loading ~/.bash_alises"

# Basics
alias h='history'
alias hu='history -a;history -n'
alias hl='history | tail -n 30'

# Listing
alias l='ls -la'
# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
  if [ -r ~/.dircolors ]; then
    eval "$(dircolors -b ~/.dircolors)"
  else
    eval "$(dircolors -b)"
  fi
  alias l='ls --color=auto'
  alias ls='ls --color=auto'
  #alias dir='dir --color=auto'
  #alias vdir='vdir --color=auto'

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
  alias ltree="eza --tree --level=2  --icons --git"
fi

# Clipboard
if ! command -v "pbcopy" >/dev/null; then
  if command -v "xclip" >/dev/null; then
    alias pbcopy="xclip -selection clipboard"
    alias pbpaste="xclip -selection clipboard -o"
  else
    alias pbcopy="xsel --clipboard --input"
    alias pbpaste="xsel --clipboard --output"
  fi
fi

# Navigation by https://github.com/omerxx/dotfiles/blob/c6fb1b40b15140f597f374f3ad92ae632f590e35/zshrc/.zshrc#L140-L144
cx() { cd "$@" && l; }
fcd() { cd "$(find . -type d -not -path '*/.*' | fzf)" && l; }
f() { find . -type f -not -path '*/.*' | fzf | pbcopy; }
fv() { "$(find . -type f -not -path '*/.*' | fzf)"; }

# Editors
alias co='code' # already in PATH
if [[ -n "${WSL_DISTRO_NAME}" ]]; then
  alias ci='/mnt/c/Program\ Files/Microsoft\ VS\ Code\ Insiders/bin/code-insiders'
else
  alias ci='/c/Program\ Files/Microsoft\ VS\ Code\ Insiders/bin/code-insiders'
fi

# File managers 
if command -v "gio" > /dev/null; then
  alias fm='gio open'
fi
alias mc='mc --nosubshell'

# Miscellaneous
alias sun='curl wttr.in/Janowice+Wielkie'

if command -v "batcat" >/dev/null && ! command -v "bat" >/dev/null; then
  alias bat=batcat
fi
