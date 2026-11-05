FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=America/Denver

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
        libarmadillo-dev && \
    ln -s /usr/bin/fdfind /usr/local/bin/fd && \
    locale-gen en_US.UTF-8 && \
    rm -rf /var/lib/apt/lists/*
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

RUN userdel -r ubuntu 2>/dev/null || true && \
    useradd -m -s /bin/bash -u 1000 dev && \
    echo "dev ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/dev && \
    chmod 0440 /etc/sudoers.d/dev

# NEW: Python virtual environment owned by dev, so you can pip install more later
RUN python3 -m venv /opt/venv && chown -R dev:dev /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY jnb.sh /usr/local/bin/jnb
RUN chmod +x /usr/local/bin/docker-entrypoint.sh /usr/local/bin/jnb
# NEW: jnb script copied in above

USER dev

# NEW: Python libraries, installed as dev into the venv
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir \
        numpy \
        pandas \
        scikit-learn \
        matplotlib \
        jupyter \
        notebook
#
# Rust via rustup, installed for the dev user into /home/dev/.cargo
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | \
    sh -s -- -y --profile minimal \
        --component rustfmt \
        --component clippy \
        --component rust-src \
        --component rust-analyzer

ENV PATH="/home/dev/.cargo/bin:${PATH}"
WORKDIR /work

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["bash"]
