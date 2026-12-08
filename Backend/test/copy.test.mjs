import assert from "node:assert/strict";
import { test } from "node:test";
import { decodeCopy, renderCopy } from "../public/version/copy.mjs";

const example = {
  v: 1, title: "Lemon & basil — my version", servings: 3,
  ingredients: [{name: "Pasta", amount: "375 g"}, {name: "Lemon", amount: "1½ whole"}],
  steps: [{title: "Toss", body: "Stir until glossy.", minutes: 2}],
  notes: ["Preserve a little pasta water."]
};

function encode(copy) {
  return "#v1." + Buffer.from(JSON.stringify(copy)).toString("base64url");
}

test("decodes the iPhone's v1 base64url contract including non-ASCII text", () => {
  assert.deepEqual(decodeCopy(encode(example)), example);
});

test("rejects malformed, truncated, unsupported and oversized copies", () => {
  const invalid = [
    "", "#v2.", "#v1.%2f", encode({ ...example, v: 2 }),
    encode({ ...example, ingredients: [null] }), encode({ ...example, servings: 0 }),
    encode({ ...example, steps: [] }), encode({...example, notes: [7]}),
    encode({ ...example, steps: [{title: "Cook", body: "Heat", minutes: -1}] }),
    encode({ ...example, title: "x".repeat(401) }), encode({ ...example, notes: ["x".repeat(3601)] }),
    "#v1." + "a".repeat(12001), encode(example).slice(0, -4)
  ];
  for (const hash of invalid) assert.throws(() => decodeCopy(hash));
});

test("keeps recipe and note text in text nodes with no interpreted markup", () => {
  function node(tag) {
    return {
      tag, textContent: "", children: [],
      append(...children) { this.children.push(...children); },
      replaceChildren(...children) { this.children = children; }
    };
  }
  const main = node("main");
  const document = { createElement: node, getElementById: () => main };
  const literal = "<i>My version</i>";
  renderCopy(document, {...example, title: literal});
  assert.equal(document.title, literal + " · FORK / FORM");
  assert.equal(main.children[0].children[1].tag, "h1");
  assert.equal(main.children[0].children[1].textContent, literal);
  assert.deepEqual(main.children.map(item => item.tag), ["section", "h2", "ul", "h2", "ol", "section"]);
  assert.equal(main.children[2].children[1].children[1].textContent, "1½ whole");
  assert.equal(main.children[4].children[0].children[1].textContent, "2 MIN");
  assert.equal(main.children[5].children[1].textContent, example.notes[0]);
});
