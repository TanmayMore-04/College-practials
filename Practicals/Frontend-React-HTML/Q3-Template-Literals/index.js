// Assignment 1 - Set A - Q3: Template Literals
// Accept student information (Name, Course, Marks, College) and format
// into a multi-line report card using template literals and backticks.

const readline = require("readline");

function formatReportCard(name, course, marks, college) {
  return `========================================
           STUDENT REPORT CARD
========================================
Name    : ${name}
Course  : ${course}
Marks   : ${marks} / 100
College : ${college}
Status  : ${Number(marks) >= 40 ? "PASS" : "FAIL"}
========================================`;
}

// If piped or run interactively, prompt user; otherwise provide sample fallback.
if (process.argv.includes("--demo")) {
  console.log(
    formatReportCard(
      "Aarav Sharma",
      "M.Sc. (Computer Applications)",
      88,
      "Modern College, Ganeshkhind, Pune"
    )
  );
} else {
  const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
  });

  rl.question("Enter Student Name: ", (name) => {
    rl.question("Enter Course: ", (course) => {
      rl.question("Enter Marks: ", (marks) => {
        rl.question("Enter College: ", (college) => {
          console.log("\n" + formatReportCard(name, course, marks, college));
          rl.close();
        });
      });
    });
  });
}
