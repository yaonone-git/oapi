FROM calciumion/new-api:latest

USER root

RUN set -eux; \
    apt-get update; \
    apt-get install -y --only-upgrade --no-install-recommends \
        libgnutls30 \
        perl-base; \
    echo "=== Installed versions ==="; \
    dpkg-query -W -f='${Package}: ${Version}\n' \
        libgnutls30 \
        perl-base; \
    rm -rf /var/lib/apt/lists/*

USER 10014
