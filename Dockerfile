FROM debian:12-slim AS fetch

ARG TARGETARCH

RUN apt-get update && \
    apt-get install -y --no-install-recommends curl ca-certificates jq

RUN case "$TARGETARCH" in \
      arm64) FEED=linux-arm64 ;; \
      amd64) FEED=linux-x64 ;; \
      *) echo "Unsupported arch: $TARGETARCH" && exit 1 ;; \
    esac && \
    DEB_URL="$(curl -fsSL "https://api2.cursor.sh/updates/api/download/stable/$FEED/sand" | jq -r .debUrl)" && \
    echo "Downloading $DEB_URL" && \
    curl -fL -o /tmp/grok-bot.deb "$DEB_URL" && \
    dpkg-deb -x /tmp/grok-bot.deb /out

FROM jlesage/baseimage-gui:debian-12-v4

RUN add-pkg \
        libgtk-3-0 libnss3 libasound2 libgbm1 libxss1 libxtst6 \
        libatspi2.0-0 libuuid1 libsecret-1-0 libnotify4 libxkbfile1 \
        libdrm2 libxshmfence1 libcups2 libxrandr2 libxdamage1 libxcomposite1 \
        firefox-esr xdg-utils fonts-dejavu-core fonts-noto-color-emoji \
        tint2

COPY --from=fetch /out/ /
RUN ln -s "/opt/Grok Bot/grok-bot" /usr/bin/grok-bot

COPY --chmod=755 startapp.sh /startapp.sh
RUN set-cont-env APP_NAME "Grok Bot"
