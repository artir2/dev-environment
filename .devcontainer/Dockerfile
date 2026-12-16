FROM node:24-bookworm-slim AS node
FROM gcc:15
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/npm
RUN ln -s ../lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
 && ln -s ../lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx
ARG USER_UID=1000
ARG USER_GID=1000
COPY packages.txt setup.sh /opt/bootstrap/
RUN DEBIAN_FRONTEND=noninteractive bash /opt/bootstrap/setup.sh system \
 && rm -rf /var/lib/apt/lists/* \
 && groupadd -g "$USER_GID" vscode \
 && useradd -m -s /bin/bash -u "$USER_UID" -g vscode vscode \
 && install -d -o vscode -g vscode /workspaces
WORKDIR /workspaces/dev-environment
COPY --chown=vscode:vscode . .
USER vscode
ENV PATH="/home/vscode/.local/bin:${PATH}" NPM_CONFIG_PREFIX="/home/vscode/.local"
RUN bash setup.sh claude && bash setup.sh doctor && python3 -m pytest -v
CMD ["sleep", "infinity"]
