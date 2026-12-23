import { createServer } from "node:http";
import { WebSocket, WebSocketServer } from "ws";
import { dailyEdition } from "./edition.mjs";

const dropURL = "https://www.dropbox.com/scl/fi/d475br6bhp1yr8u5nqsy9/Polo16.json?rlkey=1bx724anjtgaujkyiigi3x929&dl=1";

const server = createServer((request, response) => {
  const path = request.url?.split("?")[0];
  const headers = { "Content-Type": "application/json; charset=utf-8", "Cache-Control": "no-store" };
  if (request.method === "GET" && path === "/api/edition") {
    response.writeHead(200, headers).end(JSON.stringify(dailyEdition()));
  } else if (request.method === "GET" && path === "/api/drop") {
    response.writeHead(200, { ...headers, "Content-Type": "text/plain; charset=utf-8" }).end(dropURL);
  } else if (request.method === "GET" && path === "/api/live") {
    response.writeHead(426, { ...headers, Upgrade: "websocket" }).end(JSON.stringify({ error: "WebSocket connection required" }));
  } else {
    response.writeHead(404, headers).end(JSON.stringify({ error: "Route not found" }));
  }
});

const sockets = new WebSocketServer({ noServer: true, maxPayload: 2048, perMessageDeflate: false });
let publishedDate = "";
let editionTimer;

function sendEdition(socket, edition = dailyEdition()) {
  if (socket.readyState === WebSocket.OPEN) socket.send(JSON.stringify(edition));
}

function publishDateChange() {
  const edition = dailyEdition();
  if (edition.date === publishedDate) return;
  publishedDate = edition.date;
  for (const socket of sockets.clients) sendEdition(socket, edition);
}

server.on("upgrade", (request, socket, head) => {
  if (request.url?.split("?")[0] !== "/api/live") {
    socket.end("HTTP/1.1 404 Not Found\r\nConnection: close\r\n\r\n");
    return;
  }
  sockets.handleUpgrade(request, socket, head, client => sockets.emit("connection", client));
});

sockets.on("connection", socket => {
  socket.on("error", () => socket.terminate());
  sendEdition(socket);
  if (!editionTimer) {
    publishedDate = dailyEdition().date;
    editionTimer = setInterval(publishDateChange, 15000);
    editionTimer.unref();
  }
  socket.on("message", (payload, binary) => {
    if (binary) return socket.close(1003, "Text messages required");
    let message;
    try {
      message = JSON.parse(payload.toString());
    } catch {
      return socket.close(1007, "Invalid JSON");
    }
    if (message?.type === "refresh" && message.protocol === 1) {
      sendEdition(socket);
    } else {
      socket.close(1008, "Unknown request");
    }
  });
  socket.on("close", () => {
    if (!sockets.clients.size) {
      clearInterval(editionTimer);
      editionTimer = undefined;
    }
  });
});

export default server;
