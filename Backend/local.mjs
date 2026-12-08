import { createServer } from "node:http";
import { readFile } from "node:fs/promises";
import api from "./netlify/server/index.mjs";

const files = new Map([
  ["/", ["index.html", "text/html"]],
  ["/version/", ["version/index.html", "text/html"]],
  ["/version/copy.css", ["version/copy.css", "text/css"]],
  ["/version/copy.mjs", ["version/copy.mjs", "text/javascript"]]
]);

const local = createServer(async (request, response) => {
  const path = request.url?.split("?")[0];
  const file = files.get(path);
  if (!file || request.method !== "GET") {
    api.emit("request", request, response);
    return;
  }
  try {
    const data = await readFile(new URL("./public/" + file[0], import.meta.url));
    response.writeHead(200, { "Content-Type": file[1] + "; charset=utf-8" }).end(data);
  } catch {
    response.writeHead(404).end();
  }
});
local.on("upgrade", (request, socket, head) => api.emit("upgrade", request, socket, head));

const port = Number(process.env.PORT ?? 8787);
local.listen(port, "127.0.0.1", () => {
  process.stdout.write(`FORK / FORM kitchen desk on http://127.0.0.1:${local.address().port}/\n`);
});
