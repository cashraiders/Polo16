# FORK / FORM kitchen desk

The iPhone home screen receives the daily featured recipe through a persistent WebSocket. The server rotates through six photographed recipes at midnight UTC and publishes the change to connected clients. New connections receive the current edition immediately. The app caches the last edition and retries automatically while active. Shopping items, menu plans, timers and saved recipe versions stay on the device. When someone chooses to share a version, the app can create a read-only recipe link. The fragment following the # contains the snapshot. Browsers render it locally and omit the fragment from HTTP requests. Anyone with the full link can read the copy. Future recipe edits leave that copy intact.

## Publish the folder

1. Sign in to a Netlify team with access to Netlify Server. During Early Access it is available on credit-based plans, including Free, and Enterprise plans with credits enabled. [Netlify Server availability](https://docs.netlify.com/build/server/#early-access)
2. Open the signed-in Netlify Drop page and drag the entire **Backend** folder onto it. Keep the project public so iPhones can connect. Netlify installs the pinned WebSocket library, builds with Node 24 and discovers the server entry point. [Deploy with drag and drop](https://docs.netlify.com/manage/projects/add-new-project/#use-drag-and-drop-to-publish)
3. Under the project’s domain settings, choose the project name **forkform-kitchen-desk**. The iPhone build includes the corresponding address. If that name belongs to another account, choose an available name and change the hostname in **RecipeEngineering/ServiceEditorialFeed.swift** before building the iPhone app. A new Netlify deployment receives a generated address until the owner names the project.
4. Open the published site. Its home page displays the current recipe and **WebSocket connected** once the handshake completes. The app uses that same feed whenever it is in the foreground.

The owner performs deployment once. App users need no account, token or server settings. For command-line deployments run `netlify deploy --build --prod` from this folder, with Netlify CLI 27.17.0 or later and the intended project linked. [Server deployment](https://docs.netlify.com/build/server/get-started/#deploy)

## Run locally

Use Node 24 or later. Run `npm ci`, then `npm test` to verify the rotation, HTTP endpoint, WebSocket upgrade, refresh messages and rejected inputs. Run `npm start` for the local status page, recipe viewer and API at port 8787. The local process binds to loopback. A development client can use the ServiceEditorialFeed initializer's endpoint argument for an isolated test.

The iPhone limits each link to 9,000 bytes of JSON. Versions that exceed this limit can be shared as plain text with the native iOS share sheet.

## Endpoints

| Route | Behavior |
| --- | --- |
| `GET /api/edition` | Returns the current edition as JSON. |
| `WS /api/live` | Streams the active edition on connection and when the UTC day changes. The client can send `{"type":"refresh","protocol":1}` to request it again. |
| `GET /` | Netlify serves the published feed status page. |
| `GET /version/` | Opens a printable recipe copy from a v1 base64url JSON fragment. The viewer validates the payload before displaying recipe text. |

Edit the six recipe IDs and corresponding titles in `netlify/server/edition.mjs` to change the rotation. IDs must match recipes packaged with the iPhone build. Connections can reconnect to any instance because an edition is determined by the UTC date.
