# Roblox Studio synchronization

## Layout and scope

Rojo 7.6.1 is installed with `bash setup.sh rojo` in `~/.local/bin/rojo`.
`../../roblox/default.project.json` syncs only these dedicated folders:

| Files | Studio location |
| --- | --- |
| `../../roblox/src/shared` | `ReplicatedStorage/AIWorkspaceShared` |
| `../../roblox/src/server` | `ServerScriptService/AIWorkspaceServer` |
| `../../roblox/src/client` | `StarterPlayer/StarterPlayerScripts/AIWorkspaceClient` |

Terrain, Workspace buildings, and existing scripts elsewhere are outside the
mapped paths. Unknown instances are preserved at the DataModel and mapped
service levels. The three AIWorkspace folders belong to Rojo: use unique names
if your place already contains folders with those names. Review the plugin's
initial sync changes before accepting them. Save a backup of the existing place.

## Connect Windows Studio to this container

1. Open `../../Common.code-workspace` in VS Code. Run **Roblox: Start sync** from
   **Terminal → Run Task**. Leave the task running.
2. In VS Code's **Ports** panel, forward port **34872** to local port **34872**.
   The devcontainer also declares this forwarding for future container sessions.
   Keep the forwarded port private. If the local port is occupied, choose another
   local port and use that number in Studio. Do not use a public HTTPS preview URL.
3. On Windows, install the official **Rojo 7** Studio plugin from the link below.
   Open the existing place, then use the Rojo plugin's Connect action with
   host `localhost` and port `34872` (or your chosen forwarded local port).
4. Review and accept the initial sync for the three mapped folders.
5. Edit a `.luau` file in this workspace and save. It should update in Studio.
   Press Play and check Output for the server and client sync confirmation lines.

The loopback server requires a local TCP forward to the machine running Studio.
If this environment is accessed only through a browser, open it in desktop VS Code
with the appropriate remote connection or establish an SSH local TCP tunnel first.
A web preview link alone does not provide the Studio connection.

## Workflow for all AI agents

Read `.github/AI.md`. Put new Roblox code in `../../roblox/src/`; use `.server.luau`
for server scripts, `.client.luau` for client scripts, and `.luau` for modules.
Run **Roblox: Check project** after structural changes. Studio Play testing must
be reported separately; a successful Rojo build is not a gameplay test.

Treat this setup as disk → Studio synchronization. Edit mapped scripts in the
workspace. It does not import the current place, terrain, or existing scripts
from Studio. Import existing scripts deliberately before mapping them. Do not
replace the map with the small generated validation place.

If the published place ID is known, add `servePlaceIds: [PLACE_ID]` to the project
to restrict connections. It is currently omitted because no ID was provided.

## Reinstall on another machine

Run `bash setup.sh rojo` from the Environment repository to install the verified
Rojo 7.6.1 CLI in `~/.local/bin`. The shared workspace tasks invoke `rojo` from
the user's PATH.

- Installation and Studio plugin: https://rojo.space/docs/v7/getting-started/installation/
- Project settings: https://rojo.space/docs/v7/project-format/
- Roblox workflow: https://create.roblox.com/docs/projects/rojo
