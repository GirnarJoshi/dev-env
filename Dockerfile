FROM ubuntu:24.04

# Stop apt from pausing to ask questions (like timezone) during the build
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=America/Denver

# Base tools: compilers, git, downloaders, and search tools LazyVim uses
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
        fd-find && \
    ln -s /usr/bin/fdfind /usr/local/bin/fd && \
    locale-gen en_US.UTF-8 && \
    rm -rf /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# A normal user named "dev" (UID 1000) with passwordless sudo.
# Ubuntu 24.04 already has a user "ubuntu" at UID 1000, so remove it first.
RUN userdel -r ubuntu 2>/dev/null || true && \
    useradd -m -s /bin/bash -u 1000 dev && \
    echo "dev ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/dev && \
    chmod 0440 /etc/sudoers.d/dev

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

USER dev
WORKDIR /work

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["bash"]
