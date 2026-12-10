// Assignment 3 - Set A - Q2: Display project information from package.json

const pkg = require("./package.json");

console.log("=== Project Information ===");
console.log("Name       :", pkg.name);
console.log("Version    :", pkg.version);
console.log("Description:", pkg.description);
console.log("Main File  :", pkg.main);
console.log("Author     :", pkg.author);
console.log("License    :", pkg.license);
