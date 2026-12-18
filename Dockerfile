FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    SSH_PORT=2222

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash ca-certificates curl wget git nano vim-tiny tmux htop procps sudo \
    python3 python3-pip python3-venv python3-dev build-essential \
    ffmpeg unzip zip jq tini tzdata openssh-server \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app
RUN mkdir -p /data /app/bots /run/sshd \
    && ssh-keygen -A

COPY start.sh /usr/local/bin/start-container
RUN chmod +x /usr/local/bin/start-container

VOLUME ["/data"]
ENV HOME=/root
EXPOSE 2222
ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["/usr/local/bin/start-container"]
