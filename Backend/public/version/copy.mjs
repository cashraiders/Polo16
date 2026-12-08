const textEncoder = new TextEncoder();
const textDecoder = new TextDecoder("utf-8", { fatal: true });

function textField(value, limit) {
  return typeof value === "string" && value.trim().length > 0 &&
    textEncoder.encode(value).byteLength <= limit && !/[\u0000-\u0008\u000b\u000c\u000e-\u001f]/u.test(value);
}

function boundedList(value, min, max, check) {
  return Array.isArray(value) && value.length >= min && value.length <= max && value.every(check);
}

function integer(value, min, max) {
  return Number.isInteger(value) && value >= min && value <= max;
}

export function decodeCopy(hash) {
  const fragment = hash.startsWith("#") ? hash.slice(1) : hash;
  if (fragment.length > 12003 || !/^v1\.[A-Za-z0-9_-]+$/.test(fragment)) throw new Error("Invalid link");
  const encoded = fragment.slice(3).replaceAll("-", "+").replaceAll("_", "/");
  const bytes = Uint8Array.from(atob(encoded), character => character.charCodeAt(0));
  const copy = JSON.parse(textDecoder.decode(bytes));
  if (!copy || copy.v !== 1 || !textField(copy.title, 400) || !integer(copy.servings, 1, 999) ||
      !boundedList(copy.ingredients, 0, 100, item => item && textField(item.name, 400) && textField(item.amount, 200)) ||
      !boundedList(copy.steps, 1, 100, step => step && textField(step.title, 400) && textField(step.body, 3600) && integer(step.minutes, 0, 10080)) ||
      !boundedList(copy.notes, 0, 100, note => textField(note, 3600))) throw new Error("Invalid recipe");
  return copy;
}

function element(doc, tag, content, className) {
  const node = doc.createElement(tag);
  if (content !== undefined) node.textContent = content;
  if (className) node.className = className;
  return node;
}

export function renderCopy(doc, copy) {
  const hero = element(doc, "section", undefined, "hero");
  hero.append(element(doc, "p", "SHARED RECIPE COPY", "kicker"), element(doc, "h1", copy.title),
    element(doc, "p", copy.servings + (copy.servings === 1 ? " serving" : " servings")));
  const ingredients = element(doc, "ul", undefined, "ingredients");
  for (const item of copy.ingredients) {
    const row = element(doc, "li");
    row.append(element(doc, "span", item.name), element(doc, "span", item.amount, "amount"));
    ingredients.append(row);
  }
  const method = element(doc, "ol");
  for (const step of copy.steps) {
    const row = element(doc, "li");
    row.append(element(doc, "h3", step.title));
    if (step.minutes > 0) row.append(element(doc, "span", step.minutes + " MIN", "time"));
    row.append(element(doc, "p", step.body));
    method.append(row);
  }
  const blocks = [hero, element(doc, "h2", "Ingredients"),
    copy.ingredients.length ? ingredients : element(doc, "p", "No ingredients included in this copy."),
    element(doc, "h2", "Method"), method];
  if (copy.notes.length) {
    const notes = element(doc, "section", undefined, "notes");
    notes.append(element(doc, "h2", "Notes"), ...copy.notes.map(note => element(doc, "p", note)));
    blocks.push(notes);
  }
  doc.getElementById("recipe").replaceChildren(...blocks);
  doc.title = copy.title + " · FORK / FORM";
}

function loadCopy() {
  const print = document.getElementById("print");
  try {
    renderCopy(document, decodeCopy(location.hash));
    print.hidden = false;
  } catch {
    const main = document.getElementById("recipe");
    main.replaceChildren(element(document, "h1", "Recipe link unavailable"),
      element(document, "p", "Open the complete link shared from FORK / FORM. The part after the # contains the recipe copy."));
    document.title = "Recipe copy · FORK / FORM";
    print.hidden = true;
  }
}

if (typeof window !== "undefined") {
  document.getElementById("print").addEventListener("click", () => window.print());
  window.addEventListener("hashchange", loadCopy);
  loadCopy();
}
