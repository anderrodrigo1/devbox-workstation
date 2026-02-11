# 🚀 DevBox - Estação de Desenvolvimento Portátil

> Ambiente de desenvolvimento Docker completo com **100+ ferramentas CLI** (clássicas e modernas), VS Code no browser, pronto para usar em qualquer lugar!

![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04_LTS-E95420?logo=ubuntu&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?logo=docker&logoColor=white)
![VS Code](https://img.shields.io/badge/VS_Code-Server-007ACC?logo=visualstudiocode&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

---

## ✨ Features

- 🐧 **Ubuntu 24.04 LTS** - Base estável e atualizada
- 🛠️ **100+ ferramentas CLI** - Clássicas Unix + Modernas Rust/Go
- 💻 **VS Code Server** - IDE completa no navegador (porta 8080)
- 🤖 **Antigravity IDE** - IDE com IA integrada
- 🐍 **Python 3** - Com pip, venv e ipython
- 📦 **Node.js via NVM** - Gerenciamento fácil de versões
- ☸️ **Kubernetes Tools** - kubectl, helm
- 🏗️ **Terraform** - Infrastructure as Code
- 🎨 **Starship Prompt** - Prompt bonito e informativo
- ⚡ **Aliases inteligentes** - Produtividade máxima

---

## 📦 Ferramentas Incluídas

### Filosofia: Clássicos + Modernos

Esta imagem mantém **AMBAS** as versões das ferramentas:
- **Modernas** são usadas como padrão via aliases
- **Clássicas** estão disponíveis com prefixo `c-` (ex: `c-ls`, `c-cat`)

### Comparativo

| Clássico | Moderno | Descrição |
|----------|---------|-----------|
| `c-ls` | `ls`→eza | Listagem com ícones e cores |
| `c-cat` | `cat`→bat | Visualização com syntax highlight |
| `grep` | `rg`→ripgrep | Busca ultra-rápida |
| `find` | `fd` | Busca simplificada |
| `cd` | `z`→zoxide | Navegação inteligente |
| `c-du` | `dusk`→dust | Uso de disco visual |
| `c-df` | `dfm`→duf | Discos montados |
| `c-ps` | `pss`→procs | Processos coloridos |
| `c-top` | `btop` | Monitor moderno |
| `diff` | `delta` | Diffs bonitos |

### Ferramentas por Categoria

<details>
<summary><b>🖥️ Sistema e Monitoramento (20+)</b></summary>

**Clássicos:** top, htop, iotop, iftop, nload, sysstat, vmstat, iostat, dstat, strace, ltrace, lsof, pstree

**Modernos:** btop, btm (bottom), procs, duf, dust, ncdu, fastfetch
</details>

<details>
<summary><b>📝 Editores (5)</b></summary>

**Clássicos:** vim, nano, ed

**Modernos:** micro, code-server (VS Code)
</details>

<details>
<summary><b>🔍 Busca e Texto (25+)</b></summary>

**Clássicos:** grep, ack, ag, sed, awk, cut, tr, sort, uniq, wc, head, tail, tee, xargs, parallel

**Modernos:** ripgrep, fd, fzf, bat, sd, choose, jq, yq, xsv, miller
</details>

<details>
<summary><b>🌐 Rede (30+)</b></summary>

**Clássicos:** curl, wget, ssh, ping, netcat, nmap, mtr, traceroute, whois, telnet, ftp, rsync, tcpdump, iperf3

**Modernos:** httpie, xh, curlie, dog, mosh, rclone
</details>

<details>
<summary><b>📁 Arquivos e Navegação (15+)</b></summary>

**Clássicos:** ls, find, tree, locate, rename

**Modernos:** eza, lsd, fd, zoxide, yazi, broot
</details>

<details>
<summary><b>🔧 Git (10+)</b></summary>

**Clássicos:** git, git-lfs, git-flow, patch, diff

**Modernos:** lazygit, tig, gh, delta
</details>

<details>
<summary><b>🏗️ IaC e Cloud (5+)</b></summary>

terraform, kubectl, helm, duckdb

Scripts opcionais: AWS CLI, Azure CLI, GCloud SDK, OCI CLI
</details>

---

## 💻 VS Code Server

O DevBox inclui **code-server** - VS Code completo no navegador!

### Acessar VS Code

```bash
# Inicie o container
docker-compose up -d

# Acesse no navegador
http://localhost:8080

# Senha padrão: devbox123
```

### Iniciar Manualmente

```bash
# Dentro do container
code-server --bind-addr 0.0.0.0:8080 ~/projects

# Ou use o alias
code-server-start
```

---

## 🚀 Quick Start

### Opção 1: Docker Compose (recomendado)

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/devbox.git
cd devbox

# Build e inicia
docker-compose up -d

# Abre shell
docker-compose exec devbox bash

# Acessa VS Code
# http://localhost:8080
```

### Opção 2: Docker Run

```bash
# Build
docker build -t devbox:latest .

# Executa com VS Code
docker run -it \
  --name devbox \
  --hostname devbox \
  -p 8080:8080 \
  -v ~/projects:/home/anderson/projects \
  -v ~/.ssh:/home/anderson/.ssh:ro \
  -e PASSWORD=suasenha \
  devbox:latest
```

### Opção 3: Alias Permanente

```bash
# Adicione ao ~/.bashrc ou ~/.zshrc
alias devbox='docker run -it --rm --name devbox -p 8080:8080 -v ~/projects:/home/anderson/projects devbox:latest'

# Use
devbox
```

---

## ⌨️ Aliases Úteis

### Comandos Modernos vs Clássicos

```bash
# Moderno (padrão)    # Clássico (com c-)
ls                     c-ls
cat arquivo.txt        c-cat arquivo.txt
grep pattern           c-grep pattern
du -h                  c-du
df -h                  c-df
```

### Git
```bash
lg          # lazygit (TUI)
gs          # git status
gl          # git log graph
gd          # git diff (com delta)
```

### Docker
```bash
dps         # docker ps formatado
dex nome    # docker exec -it
dlogs nome  # docker logs -f
```

### Kubernetes
```bash
k           # kubectl
kgp         # get pods
kl          # logs -f
```

### FZF Power
```bash
fe          # Edita arquivo com preview
fcd         # cd com preview
fgb         # Git checkout branch interativo
fdex        # Docker exec interativo
fssh        # SSH interativo
```

### Correção de Comandos
```bash
fuck        # Corrige último comando (thefuck)
fk          # Alias alternativo
```

---

## 🖥️ Uso no WSL

```bash
# Monte sua pasta do Windows
docker run -it \
  --name devbox \
  -p 8080:8080 \
  -v /mnt/c/Users/SeuUsuario/Projects:/home/anderson/projects \
  devbox:latest

# Acesse VS Code em http://localhost:8080
# Ou use Antigravity
antigravity .
```

---

## ☁️ Cloud CLIs (Instalação Sob Demanda)

Para manter a imagem enxuta, Cloud CLIs são instaladas quando necessário:

```bash
# AWS CLI (~150MB)
./scripts/install-cloud-aws.sh

# Azure CLI (~700MB)
./scripts/install-cloud-azure.sh

# Google Cloud SDK (~800MB)
./scripts/install-cloud-gcp.sh

# Oracle Cloud CLI (~100MB)
./scripts/install-cloud-oci.sh
```

---

## 📁 Estrutura do Projeto

```
devbox/
├── Dockerfile              # Build da imagem (~100+ ferramentas)
├── docker-compose.yml      # Orquestração com VS Code
├── .dockerignore
├── config/
│   ├── .bashrc             # Shell + starship + zoxide + atuin
│   ├── .bash_aliases       # Aliases (clássicos c- + modernos)
│   ├── .tmux.conf          # Tmux configurado
│   ├── .vimrc              # Vim moderno
│   ├── .gitconfig          # Git + delta
│   └── starship.toml       # Prompt customizado
├── scripts/
│   ├── install-cloud-aws.sh
│   ├── install-cloud-azure.sh
│   ├── install-cloud-gcp.sh
│   └── install-cloud-oci.sh
├── docs/infra/
│   └── dev-workstation-brainstorm.md
└── README.md
```

---

## 🆘 Troubleshooting

### Permissões de arquivo
```bash
docker build --build-arg USER_UID=$(id -u) --build-arg USER_GID=$(id -g) -t devbox:latest .
```

### Cores não funcionam
```bash
echo $TERM  # Deve ser xterm-256color
```

### Ícones quebrados
Instale uma [Nerd Font](https://www.nerdfonts.com/) no terminal host.

### code-server não abre
```bash
# Verifique se a porta está livre
lsof -i :8080

# Inicie manualmente
code-server --bind-addr 0.0.0.0:8080 ~/projects
```

---

## 📊 Tamanho Estimado

| Componente | Tamanho |
|------------|---------|
| Base Ubuntu 24.04 | ~80 MB |
| Ferramentas apt | ~500 MB |
| Ferramentas binárias | ~400 MB |
| code-server | ~200 MB |
| Node.js (NVM) | ~200 MB |
| Python + deps | ~150 MB |
| **Total** | **~1.5-2 GB** |

---

## 📝 Licença

MIT License - Sinta-se livre para usar e modificar!

---

## 🙏 Créditos

Criado com ❤️ por **anderson** + **AI Assistant**

Inspirado por:
- [Modern Unix](https://github.com/ibraheemdev/modern-unix)
- [Awesome CLI Apps](https://github.com/agarrharr/awesome-cli-apps)
- [code-server](https://github.com/coder/code-server)
