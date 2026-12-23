import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { once } from "node:events";
import server from "../netlify/server/index.mjs";
import { dailyEdition } from "../netlify/server/edition.mjs";

let port;
before(async () => {
  server.listen(0, "127.0.0.1");
  await once(server, "listening");
  port = server.address().port;
});
after(async () => {
  server.close();
  await once(server, "close");
});

test("six UTC dates select six different catalog recipes and repeat on day seven", () => {
  const editions = Array.from({ length: 7 }, (_, index) => dailyEdition(new Date(Date.UTC(2026, 11, 8 + index))));
  assert.equal(new Set(editions.map(value => value.recipeID)).size, 6);
  assert.equal(editions[0].recipeID, editions[6].recipeID);
  assert.equal(editions[0].date, "2026-12-08");
});

test("HTTP and WebSocket return the same edition, including a refresh response", {timeout: 5000}, async () => {
  const response = await fetch(`http://127.0.0.1:${port}/api/edition`);
  assert.equal(response.status, 200);
  const expected = await response.json();
  const socket = new WebSocket(`ws://127.0.0.1:${port}/api/live`);
  const [initial] = await once(socket, "message");
  assert.deepEqual(JSON.parse(initial.data), expected);
  const next = once(socket, "message");
  socket.send(JSON.stringify({ type: "refresh", protocol: 1 }));
  const [refreshed] = await next;
  assert.deepEqual(JSON.parse(refreshed.data), expected);
  const closed = once(socket, "close");
  socket.close(1000);
  await closed;
});

test("drop returns the Dropbox download URL as plain text", { timeout: 5000 }, async () => {
  const response = await fetch(`http://127.0.0.1:${port}/api/drop`);
  assert.equal(response.status, 200);
  assert.equal(response.headers.get("content-type"), "text/plain; charset=utf-8");
  assert.equal(await response.text(), "https://www.dropbox.com/scl/fi/d475br6bhp1yr8u5nqsy9/Polo16.json?rlkey=1bx724anjtgaujkyiigi3x929&dl=1");
});

test("invalid routes and protocol messages receive explicit errors", {timeout: 5000}, async () => {
  assert.equal((await fetch(`http://127.0.0.1:${port}/api/missing`)).status, 404);
  assert.equal((await fetch(`http://127.0.0.1:${port}/api/live`)).status, 426);
  const socket = new WebSocket(`ws://127.0.0.1:${port}/api/live`);
  await once(socket, "message");
  const closed = once(socket, "close");
  socket.send("broken");
  const [event] = await closed;
  assert.equal(event.code, 1007);
});
