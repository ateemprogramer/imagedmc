FROM eclipse-temurin:25-jre-resolute

RUN apt-get update && apt-get install -y \
    curl \
    lsof \
    ca-certificates \
    openssl \
    git \
    tar \
    sqlite3 \
    fontconfig \
    tzdata \
    iproute2 \
    libfreetype6 \
    tini \
    zip \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# base image already ships a user with UID 1000; reuse it as "container"
RUN EXISTING=$(getent passwd 1000 | cut -d: -f1) \
    && if [ -n "$EXISTING" ] && [ "$EXISTING" != "container" ]; then usermod -l container -d /home/container -m "$EXISTING"; else useradd -d /home/container -m -u 1000 -s /bin/bash container; fi

USER container
ENV USER=container HOME=/home/container
WORKDIR /home/container

STOPSIGNAL SIGINT

COPY --chown=container:container entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/usr/bin/tini", "-g", "--"]
CMD ["/entrypoint.sh"]
