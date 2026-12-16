<!-- markdownlint-disable-next-line -->
![marketing_assets_banner](https://github.com/user-attachments/assets/b8b4ae5c-06bb-46a7-8d94-903a04595036)
[![GitHub License](https://img.shields.io/github/license/indifferentbroccoli/s-and-box-server-docker?style=for-the-badge&color=6aa84f)](https://github.com/indifferentbroccoli/s-and-box-server-docker/blob/main/LICENSE)
[![GitHub Release](https://img.shields.io/github/v/release/indifferentbroccoli/s-and-box-server-docker?style=for-the-badge&color=6aa84f)](https://github.com/indifferentbroccoli/s-and-box-server-docker/releases)
[![GitHub Repo stars](https://img.shields.io/github/stars/indifferentbroccoli/s-and-box-server-docker?style=for-the-badge&color=6aa84f)](https://github.com/indifferentbroccoli/s-and-box-server-docker)
[![Discord](https://img.shields.io/discord/798321161082896395?style=for-the-badge&label=Discord&labelColor=5865F2&color=6aa84f)](https://discord.gg/indifferentbroccoli)
[![Docker Pulls](https://img.shields.io/docker/pulls/indifferentbroccoli/s-and-box-server-docker?style=for-the-badge&color=6aa84f)](https://hub.docker.com/r/indifferentbroccoli/s-and-box-server-docker)

Game server hosting

Fast RAM, high-speed internet

Eat lag for breakfast

[Try our S&Box server hosting free for 2 days!](https://indifferentbroccoli.com/s-and-box-server-hosting)

## S&Box Dedicated Server Docker

A Docker container for running an S&Box dedicated server. Server files are downloaded with
[DepotDownloader](https://github.com/SteamRE/DepotDownloader). The server binary is
Windows-only and runs via Wine.

## Server Requirements

No official server requirements exist. Usage depends on the game package. Start with 2 CPU cores and 4 GB RAM and adjust from there; high single-core clock speed matters more than core count.

## How to use

Copy the .env.example file to a new file called .env. Then use either `docker compose` or `docker run`

> [!IMPORTANT]
> The server runs as user and group 1000, not root. The folder you mount must be owned by that user, for example `sudo chown -R 1000:1000 ./server-files`.
> To use a different id, set `user: "1001:1001"` in docker compose or `--user 1001:1001` with docker run, and give your folder to that id instead.

### Docker compose

```yaml
services:
  s-and-box:
    platform: linux/amd64
    image: indifferentbroccoli/s-and-box-server-docker
    restart: unless-stopped
    container_name: s-and-box
    stop_grace_period: 30s
    ports:
      - 27015:27015/udp
      - 27016:27016/udp
    env_file:
      - .env
    volumes:
      - ./server-files:/data/server-files
```

Then run:

```bash
docker compose up -d
```

### Docker Run

```bash
docker run -d \
    --restart unless-stopped \
    --name s-and-box \
    --stop-timeout 30 \
    -p 27015:27015/udp \
    -p 27016:27016/udp \
    --env-file .env \
    -v ./server-files:/data/server-files \
    indifferentbroccoli/s-and-box-server-docker
```

## Environment Variables

| Variable          | Default                                    | Info                                                                          |
|-------------------|--------------------------------------------|-------------------------------------------------------------------------------|
| SERVER_NAME       | Indifferent Broccoli S&Box Server | Name shown in the server browser                                              |
| GAME_PACKAGE                  | facepunch.sandbox                                   | Game package that loads on server startup, defaults to facepunch's sandbox package.                                                                               |
| GAME_MAP                  | facepunch.flatgrass                                   | Game map that loads on server startup, defaults to facepunch's flatgrass map.                                                                              |
| SERVER_PORT                           | 27015                                   | Server port used to connect to the server.                                                                                                                                             |
| QUERY_PORT       | 27016                                          | Query port used to show the server in the browser.                                                     |
| MAX_PLAYERS      |                                                | Optional. Maximum number of players. Leave empty to use the game package's default.                   |
| WORKSHOP_IDS                 |                                                | Downloads workshop items provided. Comma Seperated e.g. WORKSHOP_IDS=3832911306,3855248456                                                                                                       |
| WORKSHOP_COLLECTION   |                                        | Downloads all workshop items in the given collection.   |
| STEAM_BRANCH      | public                                     | Steam branch to install                                                       |
| SERVER_TOKEN                  |                                            | Optional. A [Steam game server](https://steamcommunity.com/dev/managegameservers) login token gives the server a persistent Steam ID across restarts.                                                                              |
| LOCAL_HTTP   | false                                          | Setting to true will let the server access any local URL from the server instead of 80/443/8080/8443.                              |
| STEAM_BRANCH             | public                                           | Steam branch to install. Leave empty for the default public branch.                                                                              |
| UPDATE_ON_START                         | false                                                 | Will automatically update the server on startup if set to true.                                                                                                                                                 |

## Port Forwarding

Forward the following ports to your server:

* `27015/udp` - Game port
* `27016/udp` - Query port

## Support

For issues and questions:
* GitHub Issues: [Report an issue](https://github.com/indifferentbroccoli/s-and-box-server-docker/issues)
* Game Server Hosting: [indifferentbroccoli.com](https://indifferentbroccoli.com)
-->
