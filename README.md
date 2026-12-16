# Portable development environment

Use this folder as the configuration checkout on a new Linux machine, VM or container.
Keep CPP, k8s, python and roblox_projects beside it. Each has independent Git history.
No project sources, SSH keys, login sessions, home directories or Git identities are included.

## Linux host or VM

Use a regular account on Debian 13 or recent Ubuntu with Bash, sudo and Python 3.9+.
Extract the bundle under a dedicated development directory. From dev-environment run

```bash
bash setup.sh system
bash setup.sh user
export PATH="$HOME/.local/bin:$PATH"
bash setup.sh doctor
python3 projects.py all
```

The system step installs packages from packages.txt via apt. The user step installs
Node 24 with npm from nodejs.org for x86_64 or arm64 if needed, checking the release
checksum. The user step and Docker image include Claude Code 2.1.348 on fresh installs.
Existing Claude installations are preserved. Run `bash setup.sh claude` for a standalone
install with npm available, then `claude auth login` on each machine.
Add the export to your shell profile for new sessions. Existing conflicting
user binaries are left alone. Other distributions can use Docker or install equivalent
packages manually. Compiler versions follow the host distribution.

## Docker image and pods

Run from the root of this configuration folder. Docker builds the base tools and
configuration into the image and runs offline checks. The build needs network access.

```bash
docker build -f .devcontainer/Dockerfile -t artir2-dev:local .
docker run -d --name artir2-dev -v artir2-work:/workspaces artir2-dev:local
docker exec -it -w /workspaces/dev-environment artir2-dev bash
python3 projects.py all
```

Docker initializes a fresh named volume from the image. Existing volumes retain
their older configuration. Back up changes before replacing any volume.
To transfer the built image without a registry, run `docker save artir2-dev:local | gzip > ../dev-image.tar.gz`.
On the target of the same architecture run `gzip -dc dev-image.tar.gz | docker load`.
Volume data and accounts travel separately. For a pod, mount persistent storage
writable by UID 1000 at /workspaces. An empty Kubernetes volume hides image files.
Seed it from the archive before running the commands. For a local bind mount,
put dev-environment inside a dedicated parent and mount that parent at /workspaces.
Set USER_UID and USER_GID build arguments to match the owner if necessary.

## Editor and optional tools

Open this folder in VS Code Dev Containers or attach to the running container.
Ensure sibling checkouts are on persistent storage before rebuilding a container.
Open Common.code-workspace for the combined view or a single project for isolation.
AI launch tasks start in the active saved file's directory. The shared agent rules
and profiles apply to the configuration folder. Project instructions stay independent.

- `bash setup.sh editor` installs the listed extensions via an existing VS Code CLI.
- `bash setup.sh agents` installs Codex, Gemini, Copilot, Cursor Agent and Claude Code.
  Review the vendor downloads in .devcontainer/setup-agent-clis.sh first. This
  optional step executes remote installers. Sign in individually on the new machine.
- `bash setup.sh rojo` installs Rojo 7.6.1 for Linux x86_64 in ~/.local/bin,
  checking the executable against the original workspace digest. Use project-specific
  versions where required. Dev Containers forward port 34872.
- `bash setup.sh doctor` checks required tools and reports missing optional tools.
  Run `python3 -m pytest -v` for offline tests.

User installations live in the home directory. Persist that directory privately or
repeat optional steps after recreating a container. No sandbox restrictions are disabled.
Version tags and vendor installers can change. Transfer a built image for exact reuse.

## Independent checkouts

Run `python3 projects.py CPP` for one project or use k8s, python or roblox_projects.
Matching clones remain untouched. Occupied paths are rejected. A failed clone does
not stop other projects. Authenticate through Git's credential helper for private
repositories and rerun the individual command. New Codespaces request read access
to artir2/python. Existing instances require separate authorization.

The separate local roblox sync project lives at ../roblox. Transfer it independently. It has no GitHub remote yet. Its launch tasks use the Rojo CLI installed by `bash setup.sh rojo` in `~/.local/bin`.
