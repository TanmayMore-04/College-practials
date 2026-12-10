// Assignment 1 - Set B - Q2: Spread Operator
// Merge frontendSkills and backendSkills into fullStackSkills using spread (...)

const frontendSkills = ["HTML5", "CSS3", "JavaScript", "React.js"];
const backendSkills = ["Node.js", "Express.js", "PostgreSQL", "PL/pgSQL"];

const fullStackSkills = [...frontendSkills, ...backendSkills];

console.log("Frontend Skills:", frontendSkills);
console.log("Backend Skills:", backendSkills);
console.log("Full Stack Skills:", fullStackSkills);
