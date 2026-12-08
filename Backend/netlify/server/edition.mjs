const playlist = [
  ["lemon-ricotta-rigatoni", "Lemon Ricotta Rigatoni"],
  ["green-goddess-bowl", "Green Goddess Bowl"],
  ["charred-tomato-toast", "Charred Tomato Toast"],
  ["smoky-chickpea-skillet", "Smoky Chickpea Skillet"],
  ["blueberry-oat-pancakes", "Blueberry Oat Pancakes"],
  ["sesame-peanut-noodles", "Sesame Peanut Noodles"]
];

export function dailyEdition(date = new Date()) {
  const utcDay = Math.floor(date.getTime() / 86400000);
  const position = ((utcDay % playlist.length) + playlist.length) % playlist.length;
  const [recipeID, title] = playlist[position];
  return { type: "edition", protocol: 1, date: date.toISOString().slice(0, 10), recipeID, title };
}
