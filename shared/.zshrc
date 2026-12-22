# Check if zplug is installed.
#
# If zplug is not installed, then install it.
if [[ ! -d ~/.zplug ]]; then
  git clone https://github.com/zplug/zplug ~/.zplug
  source ~/.zplug/init.zsh && zplug update --self
fi

# Essential for loading in zplug.
source ~/.zplug/init.zsh

# Make sure to use double quotes to prevent shell expansion.
zplug "zsh-users/zsh-syntax-highlighting"
zplug "softmoth/zsh-vim-mode"
zplug "spaceship-prompt/spaceship-prompt"
zplug "zdharma-continuum/history-search-multi-word"

# Install packages that have not been installed yet.
if ! zplug check --verbose; then
  printf "Install? [y/N]: "
  if read -q; then
    echo; zplug install
  else
    echo
  fi
fi

# Need this for switching quickly between insert/normal in vim mode.
KEYTIMEOUT=2
MODE_CURSOR_VICMD="block"
MODE_CURSOR_VIINS="underline"

# Case-insensitive auto-complete.
zstyle ":completion:*" matcher-list "m:{a-zA-Z}={A-Za-z}"

# Select completions with arrow keys.
zstyle ":completion:*" menu select

# Color auto-completion on "cd".
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Color of the multi history highlight
zstyle ":history-search-multi-word" highlight-color "bg=magenta,fg=brightblack"

# Load zplug plugins.
zplug load


###########
# HISTORY #
###########

# Preserve history when session exits.
export HISTFILE=~/.zsh_history
export HISTSIZE=10000
export SAVEHIST=10000

# Make "!!" show the last command rather than execute it.
setopt histverify


##########################
# USE VIM FOR EVERYTHING #
##########################

# Preferred editor.
export EDITOR='vim'

# Open the current command line in vim when pressing the "v" key.
bindkey -v


###########
# ALIASES #
###########

# Make grep colorful.
alias grep='grep --color=auto'
