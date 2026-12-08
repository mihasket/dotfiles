# History
HISTFILE=~/.histfile
HISTSIZE=10000
SAVEHIST=10000

# Completion
zstyle ':completion:*' list-colors 'di=34:ln=35:so=32:pi=33:ex=31:bd=46;34:cd=43;34:su=41;30:sg=46;30:tw=42;30:ow=43;30'
zstyle ':completion:*' menu select
autoload -Uz compinit
compinit

# Prompt (Catppuccin Mocha)
setopt prompt_subst
autoload -Uz vcs_info add-zsh-hook
add-zsh-hook precmd vcs_info
zstyle ':vcs_info:git:*' formats 'on %b'

NEWLINE=$'\n'
PROMPT='%F{#89b4fa}%~ '
PROMPT+='%F{#f5e0dc}${vcs_info_msg_0_}${NEWLINE}'
PROMPT+='%F{#eba0ac} %f'

# Aliases
alias ls="ls --color=auto"
alias youtube-dl-mp3="yt-dlp --extract-audio --audio-format mp3"

# Plugins
source ~/.zsh/catppuccin_mocha-zsh-syntax-highlighting.zsh
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/.zsh/zsh-history-substring-search/zsh-history-substring-search.zsh

# Keybindings
bindkey '^[[1;5C' forward-word                  # Ctrl+Right
bindkey '^[[1;5D' backward-word                 # Ctrl+Left
bindkey '^[[A' history-substring-search-up      # Up
bindkey '^[[B' history-substring-search-down    # Down

# PATH
typeset -U path PATH
export FLYCTL_INSTALL="$HOME/.fly"
export PNPM_HOME="$HOME/.local/share/pnpm"

path+=("$HOME/.spicetify" /usr/local/go/bin "${GOPATH:-$HOME/go}/bin")
path=("$FLYCTL_INSTALL/bin" $path)

path=("$HOME/.opencode/bin" "$PNPM_HOME/bin" $path)

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
