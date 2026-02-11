# ============================================================================
# DevBox - Aliases (Clássicos + Modernos)
# ============================================================================
# Este arquivo mantém AMBAS as versões: clássicas e modernas
# - Aliases sem prefixo usam versões modernas
# - Use prefixo 'c-' para comandos clássicos (ex: c-ls, c-cat)
# ============================================================================

# ============================================================================
# MODERNOS COMO PADRÃO (com fallback para clássicos)
# ============================================================================

# ls -> eza (com fallback)
if command -v eza &> /dev/null; then
    alias ls='eza --icons --group-directories-first'
    alias ll='eza -la --icons --group-directories-first --git'
    alias la='eza -a --icons --group-directories-first'
    alias lt='eza -laT --level=2 --icons --group-directories-first'
    alias tree='eza --tree --icons'
fi

# cat -> bat (com fallback)
if command -v batcat &> /dev/null; then
    alias cat='batcat --paging=never'
    alias bat='batcat'
    alias catp='batcat -p'
elif command -v bat &> /dev/null; then
    alias cat='bat --paging=never'
    alias catp='bat -p'
fi

# grep -> ripgrep (com fallback)
if command -v rg &> /dev/null; then
    alias rgrep='rg'
fi

# find -> fd (NÃO substitui find, apenas adiciona alias)
if command -v fd &> /dev/null; then
    alias fdfind='fd'
fi

# du -> dust (NÃO substitui du)
if command -v dust &> /dev/null; then
    alias dusk='dust'
fi

# df -> duf (NÃO substitui df)
if command -v duf &> /dev/null; then
    alias dfm='duf'
fi

# ps -> procs (NÃO substitui ps)
if command -v procs &> /dev/null; then
    alias pss='procs'
fi

# cd -> zoxide (inteligente, não substitui cd)
if command -v zoxide &> /dev/null; then
    alias j='z'
    alias ji='zi'
fi

# ============================================================================
# ALIASES PARA COMANDOS CLÁSSICOS (prefixo c-)
# ============================================================================
alias c-ls='/bin/ls --color=auto'
alias c-ll='/bin/ls -la --color=auto'
alias c-cat='/bin/cat'
alias c-grep='/bin/grep --color=auto'
alias c-find='/usr/bin/find'
alias c-du='/usr/bin/du -h'
alias c-df='/bin/df -h'
alias c-ps='/bin/ps'
alias c-top='/usr/bin/top'

# ============================================================================
# Git aliases
# ============================================================================
alias g='git'
alias gs='git status'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend'
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gpl='git pull'
alias gf='git fetch --all --prune'
alias gb='git branch'
alias gba='git branch -a'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gm='git merge'
alias gr='git rebase'
alias gri='git rebase -i'
alias gl='git log --oneline --graph -20'
alias gla='git log --oneline --graph --all -30'
alias gll='git log --pretty=format:"%C(yellow)%h%Creset %s %C(cyan)<%an>%Creset %C(green)(%cr)%Creset"'
alias gd='git diff'
alias gds='git diff --staged'
alias gst='git stash'
alias gstp='git stash pop'
alias gstl='git stash list'
alias lg='lazygit'

# ============================================================================
# Docker aliases
# ============================================================================
alias d='docker'
alias dc='docker compose'
alias dps='docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dpsa='docker ps -a --format "table {{.ID}}\t{{.Names}}\t{{.Status}}"'
alias di='docker images'
alias dex='docker exec -it'
alias dlogs='docker logs -f'
alias dstop='docker stop $(docker ps -q)'
alias dprune='docker system prune -af'
alias dvol='docker volume ls'
alias dnet='docker network ls'

# ============================================================================
# Kubernetes aliases
# ============================================================================
alias k='kubectl'
alias kx='kubectx'
alias kn='kubens'
alias kgp='kubectl get pods'
alias kgpa='kubectl get pods --all-namespaces'
alias kgs='kubectl get services'
alias kgd='kubectl get deployments'
alias kgn='kubectl get nodes'
alias kga='kubectl get all'
alias kd='kubectl describe'
alias kl='kubectl logs -f'
alias kex='kubectl exec -it'
alias kaf='kubectl apply -f'
alias kdf='kubectl delete -f'
alias kctx='kubectl config get-contexts'
alias kuse='kubectl config use-context'

# ============================================================================
# Terraform aliases
# ============================================================================
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfaa='terraform apply -auto-approve'
alias tfd='terraform destroy'
alias tfda='terraform destroy -auto-approve'
alias tff='terraform fmt -recursive'
alias tfv='terraform validate'
alias tfo='terraform output'
alias tfs='terraform state list'
alias tfw='terraform workspace'

# ============================================================================
# Python aliases
# ============================================================================
alias py='python3'
alias python='python3'
alias pip='pip3'
alias venv='python3 -m venv'
alias mkvenv='python3 -m venv .venv && source .venv/bin/activate'
alias activate='source .venv/bin/activate'
alias deact='deactivate'
alias pipr='pip install -r requirements.txt'
alias pipf='pip freeze > requirements.txt'
alias ipy='ipython'
alias pytest='python -m pytest'

# ============================================================================
# Node.js aliases
# ============================================================================
alias ni='npm install'
alias nid='npm install --save-dev'
alias nig='npm install -g'
alias nr='npm run'
alias ns='npm start'
alias nt='npm test'
alias nb='npm run build'
alias ncu='npx npm-check-updates'
alias npx='npx --yes'

# ============================================================================
# Navegação rápida
# ============================================================================
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ~='cd ~'
alias -- -='cd -'
alias proj='cd ~/projects'

# ============================================================================
# Utilitários gerais
# ============================================================================

# Limpeza
alias c='clear'
alias cls='clear'
alias clr='clear && ls'

# Histórico
alias h='history'
alias hg='history | grep'
alias hf='history | fzf --tac'

# Timestamps
alias timestamp='date +%Y%m%d_%H%M%S'
alias datestamp='date +%Y-%m-%d'
alias now='date +"%Y-%m-%d %H:%M:%S"'

# Sistema
alias path='echo $PATH | tr ":" "\n"'
alias ports='sudo lsof -i -P -n | grep LISTEN'
alias myip='curl -s ifconfig.me; echo'
alias localip='hostname -I | cut -d" " -f1'
alias mem='free -h'
alias disk='df -h'
alias cpu='lscpu'

# Rede
alias pingg='ping -c 5 google.com'
alias headers='curl -I'
alias weather='curl -s "wttr.in/?format=3"'

# Segurança
alias sha256='shasum -a 256'
alias md5='md5sum'

# Markdown preview
alias mdp='glow'

# JSON pretty print
alias json='jq .'
alias jsonp='jq -C . | less -R'

# YAML pretty print
alias yaml='yq .'

# ============================================================================
# Funções úteis
# ============================================================================

# Criar diretório e entrar
mkcd() { mkdir -p "$1" && cd "$1"; }

# Extrair qualquer arquivo compactado
extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2)   tar xjf "$1"     ;;
            *.tar.gz)    tar xzf "$1"     ;;
            *.tar.xz)    tar xJf "$1"     ;;
            *.tar.zst)   tar --zstd -xf "$1" ;;
            *.bz2)       bunzip2 "$1"     ;;
            *.rar)       unrar x "$1"     ;;
            *.gz)        gunzip "$1"      ;;
            *.tar)       tar xf "$1"      ;;
            *.tbz2)      tar xjf "$1"     ;;
            *.tgz)       tar xzf "$1"     ;;
            *.zip)       unzip "$1"       ;;
            *.Z)         uncompress "$1"  ;;
            *.7z)        7z x "$1"        ;;
            *.deb)       ar x "$1"        ;;
            *)           echo "'$1' cannot be extracted" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Buscar processos
psg() { ps aux | grep -v grep | grep -i "$1"; }

# Porta em uso
port() { lsof -i :"$1"; }

# Backup rápido de arquivo
bak() { cp "$1" "$1.bak.$(date +%Y%m%d_%H%M%S)"; }

# Git clone e cd
gclone() {
    git clone "$1" && cd "$(basename "$1" .git)"
}

# Tamanho de diretório
sizeof() { du -sh "$1"; }

# Cheatsheet rápido
cheat() { curl -s "cheat.sh/$1"; }

# Iniciar VS Code Server
code-server-start() {
    code-server --bind-addr 0.0.0.0:${CODE_SERVER_PORT:-8080} ~/projects
}

# ============================================================================
# FZF powered functions
# ============================================================================

# Editar arquivo com preview
fe() {
    local file
    file=$(fzf --preview 'batcat --style=numbers --color=always {} 2>/dev/null || cat {}')
    [ -n "$file" ] && ${EDITOR:-vim} "$file"
}

# cd para diretório com preview
fcd() {
    local dir
    dir=$(fd --type d 2>/dev/null | fzf --preview 'eza --tree --level=1 --icons {} 2>/dev/null || ls {}')
    [ -n "$dir" ] && cd "$dir"
}

# Kill processo
fkill() {
    local pid
    pid=$(ps -ef | sed 1d | fzf -m | awk '{print $2}')
    [ -n "$pid" ] && echo "$pid" | xargs kill -9
}

# Git checkout branch com fzf
fgb() {
    local branches branch
    branches=$(git branch -a | grep -v HEAD) &&
    branch=$(echo "$branches" | fzf --preview 'git log --oneline --graph -20 {}') &&
    git checkout $(echo "$branch" | sed "s/.* //" | sed "s#remotes/[^/]*/##")
}

# Git log com preview
fgl() {
    git log --oneline --color=always | 
    fzf --ansi --preview 'git show --color=always {1}' |
    awk '{print $1}' |
    xargs git show
}

# Docker exec com fzf
fdex() {
    local container
    container=$(docker ps --format '{{.Names}}' | fzf)
    [ -n "$container" ] && docker exec -it "$container" /bin/bash
}

# SSH com fzf (lê ~/.ssh/config)
fssh() {
    local host
    host=$(grep "^Host " ~/.ssh/config 2>/dev/null | awk '{print $2}' | fzf)
    [ -n "$host" ] && ssh "$host"
}

# ============================================================================
# Thefuck (correção de comandos)
# ============================================================================
if command -v thefuck &> /dev/null; then
    eval "$(thefuck --alias)"
    eval "$(thefuck --alias fk)"  # alias alternativo
fi
