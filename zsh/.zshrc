# Environment
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"
export MANPATH="$HOME/.local/share/man:${MANPATH:-}"
export DEJA_CYCLE_KEY=^N
export DEJA_ACCEPT_KEY=
export DEJA_EMPTY=off

# PATH additions
export PATH="$PATH:$HOME/.config/git"

# Shell behavior
setopt no_beep              # Disable terminal bell
setopt extended_glob        # Enable extended globbing (**, ~(foo|bar), etc.)
setopt auto_pushd           # cd pushes old dir onto the directory stack
setopt pushd_ignore_dups    # Don't push duplicate directories onto the stack
setopt interactive_comments # Allow # comments in interactive shell
setopt append_history       # Append to history file rather than overwrite
setopt share_history        # Share history across sessions in real time
setopt hist_ignore_space    # Don't record commands starting with a space
setopt hist_ignore_all_dups # Remove older duplicate entries from history
setopt hist_save_no_dups    # Don't save duplicate lines to history file
setopt hist_ignore_dups     # Don't record consecutive duplicate commands
setopt hist_find_no_dups    # Don't show duplicates when searching history
setopt hist_reduce_blanks   # Remove superfluous blanks from history entries
setopt prompt_subst         # Enable command substitution in prompt strings

HISTSIZE=5000
HISTFILE="$HOME/.zsh_history"
SAVEHIST=$HISTSIZE

# Completion and keymaps
autoload -Uz compinit
compinit

# Commands
alias n='nvim'
alias gg='lazygit'
alias oc='opencode'

cat() {
  bat "$@"
}
ls() {
  eza "$@" --git --icons=always --group-directories-first
}
tree() {
  eza -T "$@" --icons
}
cd() {
  z "$@"
}
grep() {
  rg "$@" --color=auto
}
find() {
  fd "$@"
}

# Retain access to system commands that are overwritten
alias cat_='command cat'
alias ls_='command ls'
alias grep_='command grep'
alias find_='command find'
alias cd_='builtin cd'

# Integrations
eval "$(atuin init zsh)"
eval "$(zoxide init zsh)"
eval "$(mise activate zsh)"
eval "$($(brew --prefix)/bin/zsh-patina activate)"

if [[ -r "$(brew --prefix)/share/zsh-system-clipboard/zsh-system-clipboard.zsh" ]]; then
  source "$(brew --prefix)/share/zsh-system-clipboard/zsh-system-clipboard.zsh"
fi

if [[ -r "$HOME/.local/share/deja/init.zsh" ]]; then
  source "$HOME/.local/share/deja/init.zsh"
else
  eval "$(deja init zsh)"
fi

# Initialize deja and starship last
eval "$(starship init zsh)"

# Local overrides - machine-specific settings not checked into git
if [[ -r "$HOME/.zshrc.local" ]]; then
  source "$HOME/.zshrc.local"
fi

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
