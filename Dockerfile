FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=America/Denver
ENV SHELL=/bin/bash

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        git \
        curl \
        wget \
        ca-certificates \
        unzip \
        sudo \
        locales \
        tzdata \
        less \
        ripgrep \
        fd-find \
        python3 \
        python3-dev \
        python3-venv \
        cmake \
        pkg-config \
        gdb \
        openmpi-bin \
        libopenmpi-dev \
        libarmadillo-dev \
        clangd \
        nodejs \
        npm && \
    ln -s /usr/bin/fdfind /usr/local/bin/fd && \
    locale-gen en_US.UTF-8 && \
    rm -rf /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

RUN userdel -r ubuntu 2>/dev/null || true && \
    useradd -m -s /bin/bash -u 1000 dev && \
    echo "dev ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/dev && \
    chmod 0440 /etc/sudoers.d/dev

# Python virtual environment owned by dev
RUN python3 -m venv /opt/venv && chown -R dev:dev /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"

# Neovim (stable) and tree-sitter CLI, picking the right build for Intel/AMD or ARM
RUN ARCH="$(uname -m)" && \
    case "$ARCH" in \
        x86_64)  NVIM_ARCH=x86_64; TS_ARCH=x64 ;; \
        aarch64) NVIM_ARCH=arm64;  TS_ARCH=arm64 ;; \
        *) echo "Unsupported architecture: $ARCH" && exit 1 ;; \
    esac && \
    curl -fsSL "https://github.com/neovim/neovim/releases/download/stable/nvim-linux-${NVIM_ARCH}.tar.gz" \
        | tar -xz -C /opt && \
    ln -s "/opt/nvim-linux-${NVIM_ARCH}/bin/nvim" /usr/local/bin/nvim && \
    curl -fsSL "https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-linux-${TS_ARCH}.gz" \
        | gunzip > /usr/local/bin/tree-sitter && \
    chmod +x /usr/local/bin/tree-sitter

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY jnb.sh /usr/local/bin/jnb
RUN chmod +x /usr/local/bin/docker-entrypoint.sh /usr/local/bin/jnb

USER dev

# Python libraries, installed as dev into the venv
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir \
        numpy \
        pandas \
        scikit-learn \
        matplotlib \
        jupyter \
        notebook

# Rust via rustup, installed for the dev user into /home/dev/.cargo
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | \
    sh -s -- -y --profile minimal \
        --component rustfmt \
        --component clippy \
        --component rust-src \
        --component rust-analyzer
ENV PATH="/home/dev/.cargo/bin:${PATH}"

# Your LazyVim config, with plugins downloaded at build time
COPY --chown=dev:dev nvim /home/dev/.config/nvim
RUN nvim --headless "+Lazy! sync" +qa

WORKDIR /work

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["bash"]
