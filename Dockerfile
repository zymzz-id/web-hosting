# web-hosting — universal website hosting container for Pterodactyl
# Static sites, Node.js apps, and 9Router out of the box.
FROM node:22-bookworm

LABEL org.opencontainers.image.title="web-hosting" \
      org.opencontainers.image.description="Pterodactyl egg container for website deployment & 9Router (Node.js 22, git, web tooling, 9Router preinstalled)" \
      org.opencontainers.image.source="https://github.com/zymzz-id/web-hosting" \
      org.opencontainers.image.licenses="MIT"

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
        git curl wget unzip zip ca-certificates iproute2 \
        python3 python3-pip python3-venv python-is-python3 \
        sqlite3 jq nginx-light \
    && rm -rf /var/lib/apt/lists/* \
    && npm install -g 9router@latest npm@latest && npm cache clean --force

WORKDIR /home/container

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
