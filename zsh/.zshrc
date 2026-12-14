# ~/.zshrc: zsh on Omarchy
# Mirrors /usr/share/omarchy/default/bash/rc, reusing Omarchy's shell-agnostic
# defaults and replacing the bash-only parts with zsh equivalents.

: "${OMARCHY_PATH:=/usr/share/omarchy}"
_omarchy_bash="$OMARCHY_PATH/default/bash"

# Omarchy env (EDITOR, BROWSER, BAT_THEME, MANPAGER, locale, PATH)
[[ -r $_omarchy_bash/envs ]] && source "$_omarchy_bash/envs"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=32768
SAVEHIST=$HISTSIZE
setopt APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS

# Shell behavior
setopt AUTO_CD INTERACTIVE_COMMENTS NO_BEEP
bindkey -e

# Completion
autoload -Uz compinit
compinit -d "${XDG_CACHE_HOME:-$HOME/.cache}/zcompdump-$ZSH_VERSION"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Tools (Omarchy's init, zsh flavor)
command -v mise &>/dev/null && eval "$(mise activate zsh)"

# Keep Omarchy's claude/codex/grok account dispatchers ahead of mise shims
# (bash does this in _omarchy_prioritize_agent_accounts_path)
_omarchy_prioritize_agent_accounts_path() {
  local dir="$HOME/.local/state/omarchy/agent-accounts/bin"
  [[ -d $dir ]] && path=("$dir" ${path:#$dir})
  return 0
}
_omarchy_prioritize_agent_accounts_path
precmd_functions+=(_omarchy_prioritize_agent_accounts_path)
chpwd_functions+=(_omarchy_prioritize_agent_accounts_path)
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"
[[ ${TERM:-} != dumb ]] && command -v starship &>/dev/null && eval "$(starship init zsh)"
[[ -r /usr/share/fzf/key-bindings.zsh ]] && source /usr/share/fzf/key-bindings.zsh

# Omarchy aliases and functions
[[ -r $_omarchy_bash/aliases ]] && source "$_omarchy_bash/aliases"
for _f in "$_omarchy_bash"/fns/*(N); do source "$_f"; done
unset _f _omarchy_bash

# Plugins (pacman: zsh-autosuggestions zsh-syntax-highlighting)
[[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Personal aliases (override Omarchy's)
[[ -r $HOME/.zaliases ]] && source "$HOME/.zaliases"

# Must be sourced last
[[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
