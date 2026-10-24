# Set up the prompt

autoload -Uz promptinit
promptinit
prompt devpod1

setopt histignorealldups sharehistory

# Use emacs keybindings even if our EDITOR is set to vi
bindkey -e

# Use modern completion system
autoload -Uz compinit
compinit

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

PROMPT='%F{#e35b00}%d%f %# '
export CLICOLOR=1
export LSCOLORS=ExGxFxDxCxegedabagacad

zj() {
  zellij attach -c work || zellij
}

export UBER_HOME=$HOME

alias la='ls -a'
alias -g gitsheet='~/.config/gitsheet.txt'
alias -g shellsheet='~/.config/shellsheet.txt'
alias code-inbox='cd ~/go-code/src/code.uber.internal/devexp/code_infra/code-inbox'
alias zj-run-dependencies='zellij action new-tab -l run_dependencies'
alias zj-staging='zellij action new-tab -l code_inbox_staging'
alias zj-prod='zellij action new-tab -l code_inbox_prod'


# >>> Codex installer >>>
export PATH="/home/user/.local/bin:$PATH"
# <<< Codex installer <<<
