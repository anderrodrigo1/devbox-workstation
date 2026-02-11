# ============================================================================
# DevBox - Estação de Desenvolvimento Portátil
# ============================================================================
# Imagem Docker com ferramentas CLI modernas E clássicas
# Versão: 2.0.0
# Autor: anderson
# ============================================================================

FROM ubuntu:24.04
ARG TARGETARCH

LABEL maintainer="anderson"
LABEL description="DevBox - Estação de Desenvolvimento Portátil com ferramentas CLI modernas e clássicas"
LABEL version="2.0.0"

# Evita prompts interativos durante instalação
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=America/Sao_Paulo

# Variáveis do usuário
ARG USERNAME=dev
ARG USER_UID=1001
ARG USER_GID=$USER_UID

# Porta do code-server
ARG CODE_SERVER_PORT=8080
ENV CODE_SERVER_PORT=$CODE_SERVER_PORT

# ============================================================================
# FASE 1: Atualização do sistema e ferramentas base
# ============================================================================
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y --no-install-recommends \
    ca-certificates \
    gnupg \
    lsb-release \
    software-properties-common \
    apt-transport-https \
    locales \
    tzdata \
    sudo \
    curl \
    && sed -i 's/Components: main restricted/Components: main restricted universe multiverse/' /etc/apt/sources.list.d/ubuntu.sources \
    && rm -rf /var/lib/apt/lists/*

# Configura locale
RUN locale-gen en_US.UTF-8 pt_BR.UTF-8
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

# ============================================================================
# FASE 2: Adiciona repositórios externos
# ============================================================================

# Repositório do GitHub CLI
RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | \
    gpg --dearmor -o /usr/share/keyrings/githubcli-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | \
    tee /etc/apt/sources.list.d/github-cli.list > /dev/null

# Repositório do Antigravity (comentado - descomente se disponível)
# RUN mkdir -p /etc/apt/keyrings && \
#     curl -fsSL https://us-central1-apt.pkg.dev/doc/repo-signing-key.gpg | \
#     gpg --dearmor --yes -o /etc/apt/keyrings/antigravity-repo-key.gpg && \
#     echo "deb [signed-by=/etc/apt/keyrings/antigravity-repo-key.gpg] https://us-central1-apt.pkg.dev/projects/antigravity-auto-updater-dev/ antigravity-debian main" | \
#     tee /etc/apt/sources.list.d/antigravity.list > /dev/null

# ============================================================================
# FASE 3: Instalação de pacotes principais (CLÁSSICOS + MODERNOS)
# ============================================================================
RUN apt-get update && apt-get install -y --no-install-recommends \
    # === SISTEMA E MONITORAMENTO ===
    procps \
    htop \
    iotop \
    iftop \
    nload \
    sysstat \
    strace \
    ltrace \
    lsof \
    psmisc \
    ncdu \
    tree \
    # === EDITORES DE TEXTO ===
    vim \
    nano \
    ed \
    # === GIT E CONTROLE DE VERSÃO ===
    git \
    git-lfs \
    git-flow \
    tig \
    gh \
    patch \
    diffutils \
    # === REDE E CONECTIVIDADE ===
    curl \
    wget \
    openssh-client \
    openssh-server \
    iputils-ping \
    iputils-tracepath \
    net-tools \
    iproute2 \
    dnsutils \
    netcat-openbsd \
    socat \
    nmap \
    mtr \
    traceroute \
    whois \
    telnet \
    lftp \
    rsync \
    rclone \
    sshpass \
    autossh \
    mosh \
    tcpdump \
    iperf3 \
    # === PROCESSAMENTO DE TEXTO ===
    jq \
    gawk \
    mawk \
    sed \
    grep \
    ack \
    silversearcher-ag \
    parallel \
    dos2unix \
    xxd \
    # === COMPRESSÃO E ARQUIVOS ===
    zip \
    unzip \
    p7zip-full \
    gzip \
    bzip2 \
    xz-utils \
    lz4 \
    zstd \
    tar \
    cpio \
    binutils \
    # === TERMINAL E SESSÕES ===
    tmux \
    screen \
    byobu \
    expect \
    rlwrap \
    # === BUILD E COMPILAÇÃO ===
    build-essential \
    gcc \
    g++ \
    make \
    cmake \
    ninja-build \
    autoconf \
    automake \
    libtool \
    pkg-config \
    bison \
    flex \
    # === PYTHON ===
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    python3-setuptools \
    python3-wheel \
    pipx \
    csvkit \
    # === BANCOS DE DADOS ===
    sqlite3 \
    postgresql-client \
    default-mysql-client \
    redis-tools \
    # === UTILITÁRIOS GERAIS ===
    file \
    less \
    most \
    man-db \
    manpages \
    manpages-dev \
    info \
    bash-completion \
    zsh \
    gettext \
    uuid-runtime \
    time \
    watch \
    bc \
    dc \
    findutils \
    plocate \
    rename \
    util-linux \
    coreutils \
    # === HTTP/API ===
    httpie \
    # === SEGURANÇA E CRIPTOGRAFIA ===
    openssl \
    gnupg \
    pass \
    sshfs \
    # === EXTRAS ===
    entr \
    pv \
    asciinema \
    # === NOVAS FERRAMENTAS ===
    ranger \
    aria2 \
    taskwarrior \
    age \
    && rm -rf /var/lib/apt/lists/*

# ============================================================================
# FASE 4: Ferramentas modernas via releases/binários
# ============================================================================
WORKDIR /tmp
RUN if [ "$TARGETARCH" = "amd64" ]; then \
        echo "x86_64" > /tmp/xarch && echo "amd64" > /tmp/arch && echo "x86_64" > /tmp/garch; \
    else \
        echo "aarch64" > /tmp/xarch && echo "arm64" > /tmp/arch && echo "arm64" > /tmp/garch; \
    fi

# bat (batcat) - cat moderno com syntax highlighting
RUN curl -fsSL https://github.com/sharkdp/bat/releases/download/v0.24.0/bat_0.24.0_$(cat /tmp/arch).deb -o bat.deb && \
    dpkg -i bat.deb && rm bat.deb

# fd-find - find moderno
RUN curl -fsSL https://github.com/sharkdp/fd/releases/download/v10.1.0/fd_10.1.0_$(cat /tmp/arch).deb -o fd.deb && \
    dpkg -i fd.deb && rm fd.deb

# ripgrep - grep moderno ultra-rápido
RUN curl -fsSL https://github.com/BurntSushi/ripgrep/releases/download/14.1.0/ripgrep_14.1.0-1_$(cat /tmp/arch).deb -o rg.deb && \
    dpkg -i rg.deb && rm rg.deb

# fzf - fuzzy finder
RUN curl -fsSL https://github.com/junegunn/fzf/releases/download/v0.55.0/fzf-0.55.0-linux_$(cat /tmp/arch).tar.gz | \
    tar xz -C /usr/local/bin

# eza - ls moderno
RUN curl -fsSL https://github.com/eza-community/eza/releases/download/v0.18.21/eza_$(cat /tmp/xarch)-unknown-linux-gnu.tar.gz | \
    tar xz -C /usr/local/bin

# lsd - ls deluxe (alternativa ao eza)
RUN curl -fsSL https://github.com/lsd-rs/lsd/releases/download/v1.1.5/lsd_1.1.5_$(cat /tmp/arch).deb -o lsd.deb && \
    dpkg -i lsd.deb && rm lsd.deb

# zoxide - cd inteligente
RUN curl -fsSL https://github.com/ajeetdsouza/zoxide/releases/download/v0.9.4/zoxide-0.9.4-$(cat /tmp/xarch)-unknown-linux-musl.tar.gz | \
    tar xz -C /usr/local/bin zoxide

# starship - prompt moderno
RUN curl -fsSL https://starship.rs/install.sh | sh -s -- -y

# lazygit - TUI para git
RUN curl -fsSL https://github.com/jesseduffield/lazygit/releases/download/v0.44.1/lazygit_0.44.1_Linux_$(cat /tmp/garch).tar.gz | \
    tar xz -C /usr/local/bin lazygit

# delta - git diff moderno
RUN curl -fsSL https://github.com/dandavison/delta/releases/download/0.18.2/git-delta_0.18.2_$(cat /tmp/arch).deb -o delta.deb && \
    dpkg -i delta.deb && rm delta.deb

# duf - df moderno
RUN curl -fsSL https://github.com/muesli/duf/releases/download/v0.8.1/duf_0.8.1_linux_$(cat /tmp/arch).deb -o duf.deb && \
    dpkg -i duf.deb && rm duf.deb

# dust - du moderno
RUN curl -fsSL https://github.com/bootandy/dust/releases/download/v1.1.1/dust-v1.1.1-$(cat /tmp/xarch)-unknown-linux-gnu.tar.gz | \
    tar xz --strip-components=1 -C /usr/local/bin dust-v1.1.1-$(cat /tmp/xarch)-unknown-linux-gnu/dust

# procs - ps moderno
RUN curl -fsSL https://github.com/dalance/procs/releases/download/v0.14.6/procs-v0.14.6-$(cat /tmp/xarch)-linux.zip -o procs.zip && \
    unzip procs.zip -d /usr/local/bin && rm procs.zip

# btop - top moderno
RUN curl -fsSL https://github.com/aristocratos/btop/releases/download/v1.4.0/btop-$(cat /tmp/xarch)-linux-musl.tbz -o btop.tbz && \
    tar xjf btop.tbz && cp btop/bin/btop /usr/local/bin/ && rm -rf btop btop.tbz

# yq - processador YAML moderno
RUN curl -fsSL https://github.com/mikefarah/yq/releases/download/v4.44.3/yq_linux_$(cat /tmp/arch) -o /usr/local/bin/yq && \
    chmod +x /usr/local/bin/yq

# fastfetch - system info moderno
RUN curl -fsSL https://github.com/fastfetch-cli/fastfetch/releases/download/2.21.3/fastfetch-linux-$(cat /tmp/arch).deb -o fastfetch.deb && \
    dpkg -i fastfetch.deb && rm fastfetch.deb

# micro - editor moderno simples
RUN curl -fsSL https://getmic.ro | bash && mv micro /usr/local/bin/

# atuin - shell history inteligente
RUN curl -fsSL https://github.com/atuinsh/atuin/releases/download/v18.3.0/atuin-$(cat /tmp/xarch)-unknown-linux-gnu.tar.gz | \
    tar xz --strip-components=1 -C /usr/local/bin atuin-$(cat /tmp/xarch)-unknown-linux-gnu/atuin

# hyperfine - benchmark moderno
RUN curl -fsSL https://github.com/sharkdp/hyperfine/releases/download/v1.18.0/hyperfine_1.18.0_$(cat /tmp/arch).deb -o hyperfine.deb && \
    dpkg -i hyperfine.deb && rm hyperfine.deb

# sd - sed moderno
RUN curl -fsSL https://github.com/chmln/sd/releases/download/v1.0.0/sd-v1.0.0-$(cat /tmp/xarch)-unknown-linux-gnu.tar.gz | \
    tar xz --strip-components=1 -C /usr/local/bin sd-v1.0.0-$(cat /tmp/xarch)-unknown-linux-gnu/sd

# just - command runner moderno
RUN curl -fsSL https://github.com/casey/just/releases/download/1.36.0/just-1.36.0-$(cat /tmp/xarch)-unknown-linux-musl.tar.gz | \
    tar xz -C /usr/local/bin just

# direnv - env por diretório
RUN curl -fsSL https://github.com/direnv/direnv/releases/download/v2.35.0/direnv.linux-$(cat /tmp/arch) -o /usr/local/bin/direnv && \
    chmod +x /usr/local/bin/direnv

# xsv - CSV toolkit
RUN curl -fsSL https://github.com/BurntSushi/xsv/releases/download/0.13.0/xsv-0.13.0-$(cat /tmp/xarch)-unknown-linux-musl.tar.gz | \
    tar xz -C /usr/local/bin

# miller (mlr) - processador de dados tabulares
RUN curl -fsSL https://github.com/johnkerl/miller/releases/download/v6.12.0/miller-6.12.0-linux-$(cat /tmp/arch).tar.gz | \
    tar xz --strip-components=1 -C /usr/local/bin miller-6.12.0-linux-$(cat /tmp/arch)/mlr

# bottom (btm) - monitor de sistema gráfico
RUN curl -fsSL https://github.com/ClementTsang/bottom/releases/download/0.10.2/bottom_0.10.2-1_$(cat /tmp/arch).deb -o bottom.deb && \
    dpkg -i bottom.deb && rm bottom.deb

# yazi - file manager moderno
RUN curl -fsSL https://github.com/sxyazi/yazi/releases/download/v0.3.3/yazi-$(cat /tmp/xarch)-unknown-linux-gnu.zip -o yazi.zip && \
    unzip yazi.zip && mv yazi-$(cat /tmp/xarch)-unknown-linux-gnu/yazi /usr/local/bin/ && \
    rm -rf yazi.zip yazi-$(cat /tmp/xarch)-unknown-linux-gnu

# glow - markdown renderer
RUN curl -fsSL https://github.com/charmbracelet/glow/releases/download/v2.0.0/glow_2.0.0_Linux_$(cat /tmp/garch).tar.gz | \
    tar xz -C /usr/local/bin --strip-components=1 glow_2.0.0_Linux_$(cat /tmp/garch)/glow

# fx - JSON viewer interativo
RUN curl -fsSL https://github.com/antonmedv/fx/releases/download/35.0.0/fx_linux_$(cat /tmp/arch) -o /usr/local/bin/fx && \
    chmod +x /usr/local/bin/fx

# xh - cliente HTTP moderno (alternativa ao httpie)
RUN curl -fsSL https://github.com/ducaale/xh/releases/download/v0.22.2/xh-v0.22.2-$(cat /tmp/xarch)-unknown-linux-musl.tar.gz | \
    tar xz --strip-components=1 -C /usr/local/bin xh-v0.22.2-$(cat /tmp/xarch)-unknown-linux-musl/xh

# curlie - curl + httpie
RUN curl -fsSL https://github.com/rs/curlie/releases/download/v1.7.2/curlie_1.7.2_linux_$(cat /tmp/arch).tar.gz | \
    tar xz -C /usr/local/bin curlie

# choose - cut moderno
RUN curl -fsSL https://github.com/theryangeary/choose/releases/download/v1.3.4/choose-$(cat /tmp/xarch)-unknown-linux-gnu -o /usr/local/bin/choose && \
    chmod +x /usr/local/bin/choose

# tldr - man pages simplificadas
RUN curl -fsSL https://github.com/dbrgn/tealdeer/releases/download/v1.6.1/tealdeer-linux-$(cat /tmp/xarch)-musl -o /usr/local/bin/tldr && \
    chmod +x /usr/local/bin/tldr

# zellij - terminal multiplexer moderno
RUN curl -fsSL https://github.com/zellij-org/zellij/releases/download/v0.40.1/zellij-$(cat /tmp/xarch)-unknown-linux-musl.tar.gz | \
    tar xz -C /usr/local/bin zellij

# broot - navegação de diretórios
RUN curl -fsSL https://github.com/Canop/broot/releases/download/v1.36.1/broot_1.36.1.zip -o broot.zip && \
    unzip broot.zip -d broot_temp && \
    mv broot_temp/$(cat /tmp/xarch)-linux/broot /usr/local/bin/ && \
    rm -rf broot.zip broot_temp

# ============================================================================
# FASE 5: Infrastructure as Code
# ============================================================================

# Terraform
RUN curl -fsSL https://releases.hashicorp.com/terraform/1.9.5/terraform_1.9.5_linux_$(cat /tmp/arch).zip -o terraform.zip && \
    unzip terraform.zip -d /usr/local/bin && rm terraform.zip

# kubectl
RUN curl -fsSL "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/$(cat /tmp/arch)/kubectl" -o /usr/local/bin/kubectl && \
    chmod +x /usr/local/bin/kubectl

# helm
RUN curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# DuckDB
RUN curl -fsSL https://github.com/duckdb/duckdb/releases/download/v1.1.0/duckdb_cli-linux-$(cat /tmp/arch).zip -o duckdb.zip && \
    unzip duckdb.zip -d /usr/local/bin && rm duckdb.zip

# ============================================================================
# FASE 6: VS Code Server (code-server)
# ============================================================================
RUN curl -fsSL https://code-server.dev/install.sh | sh

# ============================================================================
# FASE 7: Node.js via NVM
# ============================================================================
ENV NVM_DIR=/usr/local/nvm
RUN mkdir -p $NVM_DIR && \
    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash && \
    . $NVM_DIR/nvm.sh && \
    nvm install --lts && \
    nvm alias default 'lts/*' && \
    npm install -g yarn pnpm npm-check-updates

# ============================================================================
# FASE 8: Criação do usuário
# ============================================================================
RUN groupadd --gid $USER_GID $USERNAME && \
    useradd --uid $USER_UID --gid $USER_GID -m -s /bin/bash $USERNAME && \
    echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/$USERNAME && \
    chmod 0440 /etc/sudoers.d/$USERNAME

# ============================================================================
# FASE 9: Configuração do ambiente do usuário
# ============================================================================
USER $USERNAME
WORKDIR /home/$USERNAME

# Copia configurações
COPY --chown=$USERNAME:$USERNAME config/.bashrc /home/$USERNAME/.bashrc
COPY --chown=$USERNAME:$USERNAME config/.bash_aliases /home/$USERNAME/.bash_aliases
COPY --chown=$USERNAME:$USERNAME config/.tmux.conf /home/$USERNAME/.tmux.conf
COPY --chown=$USERNAME:$USERNAME config/.vimrc /home/$USERNAME/.vimrc
COPY --chown=$USERNAME:$USERNAME config/.gitconfig /home/$USERNAME/.gitconfig

# Cria diretórios necessários
RUN mkdir -p /home/$USERNAME/.config/starship \
    /home/$USERNAME/.config/code-server \
    /home/$USERNAME/projects \
    /home/$USERNAME/.local/bin \
    /home/$USERNAME/.local/share \
    /home/$USERNAME/.vim/undodir

# Copia configuração do starship
COPY --chown=$USERNAME:$USERNAME config/starship.toml /home/$USERNAME/.config/starship.toml

# Inicializa zoxide
RUN /usr/local/bin/zoxide init bash > /home/$USERNAME/.zoxide.bash

# Atualiza tldr cache
RUN /usr/local/bin/tldr --update || true

# ============================================================================
# FASE 10: Configuração final
# ============================================================================
ENV PATH="/home/$USERNAME/.local/bin:/usr/local/nvm/versions/node/v22.13.1/bin:$PATH"
ENV SHELL=/bin/bash

# Exponha a porta do code-server
EXPOSE 8080

# Diretório de trabalho padrão
WORKDIR /home/$USERNAME/projects

# Comando padrão - Inicia o code-server
CMD ["sh", "-c", "code-server --bind-addr 0.0.0.0:$CODE_SERVER_PORT --auth password"]
