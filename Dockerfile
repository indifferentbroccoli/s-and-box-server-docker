FROM mcr.microsoft.com/dotnet/sdk:10.0 AS depotdownloader

ARG DEPOT_DOWNLOADER_VERSION=3.4.0
RUN git clone --depth 1 --branch DepotDownloader_${DEPOT_DOWNLOADER_VERSION} \
      https://github.com/SteamRE/DepotDownloader.git /src

WORKDIR /src/DepotDownloader

RUN rm -f /src/global.json && \
    grep -rlE 'net9\.0' /src --include=*.csproj --include=*.props | xargs -r sed -i 's/net9\.0/net10.0/g' && \
    dotnet publish -c Release -r linux-x64 --self-contained true \
      -p:PublishSingleFile=true \
      -o /out

RUN chmod +x /out/DepotDownloader

FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

LABEL maintainer="support@indifferentbroccoli.com" \
      name="indifferentbroccoli/s-and-box-server-docker" \
      github="https://github.com/indifferentbroccoli/s-and-box-server-docker" \
      dockerhub="https://hub.docker.com/r/indifferentbroccoli/s-and-box-server-docker"

RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    unzip \
    procps \
    jq \
    libfontconfig1 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY --from=depotdownloader /out/ /depotdownloader/

RUN useradd -m -u 1000 -s /bin/bash steam

ENV SERVER_DIR=/data/server-files

COPY branding /branding

COPY --chown=steam:steam --chmod=755 ./scripts/*.sh /home/steam/server/

USER steam

WORKDIR /home/steam/server

STOPSIGNAL SIGTERM


HEALTHCHECK --start-period=5m \
    CMD pgrep -f "sbox-server" > /dev/null || exit 1

ENTRYPOINT ["/home/steam/server/init.sh"]