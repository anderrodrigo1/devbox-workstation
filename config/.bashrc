# ~/.bashrc: executed by bash(1) for non-login shells.

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# ============================================================================
# Histórico
# ============================================================================
HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

# ============================================================================
# Configurações do shell
# ============================================================================
shopt -s checkwinsize
shopt -s globstar
shopt -s cdspell
shopt -s autocd

# ============================================================================
# Cores
# ============================================================================
export TERM=xterm-256color
export COLORTERM=truecolor

# less com cores
export LESS='-R --use-color -Dd+r$Du+b'
export MANPAGER="sh -c 'col -bx | batcat -l man -p'"

# ============================================================================
# Variáveis de ambiente
# ============================================================================
export EDITOR=vim
export VISUAL=vim
export PAGER=less

# PATH
export PATH="$HOME/.local/bin:$PATH"

# NVM
export NVM_DIR="/usr/local/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ============================================================================
# Inicialização de ferramentas modernas
# ============================================================================

# Starship prompt
eval "$(starship init bash)"

# Zoxide (cd inteligente)
eval "$(zoxide init bash)"

# Direnv
eval "$(direnv hook bash)"

# FZF
[ -f ~/.fzf.bash ] && source ~/.fzf.bash
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --preview "batcat --style=numbers --color=always {}"'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'

# Atuin (shell history)
eval "$(atuin init bash --disable-up-arrow)"

# ============================================================================
# Completions
# ============================================================================
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Kubectl completion
command -v kubectl &>/dev/null && source <(kubectl completion bash)

# Helm completion
command -v helm &>/dev/null && source <(helm completion bash)

# ============================================================================
# Aliases
# ============================================================================
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# ============================================================================
# Mensagem de boas-vindas
# ============================================================================
echo ""
fastfetch --logo none --color blue
echo ""
echo "🚀 DevBox - Estação de Desenvolvimento Portátil"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📁 Projetos: ~/projects"
echo "📝 Ajuda: tldr <comando> ou cheat <comando>"
echo ""
