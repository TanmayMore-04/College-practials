// Assignment 2 - Set B - Q1: Student Result Promise
// Resolve with "Student Passed" if marks >= 40, else reject with "Student Failed".

function checkStudentResult(marks) {
  return new Promise((resolve, reject) => {
    if (marks >= 40) {
      resolve("Student Passed");
    } else {
      reject("Student Failed");
    }
  });
}

checkStudentResult(75)
  .then((res) => console.log("Marks 75:", res))
  .catch((err) => console.log("Marks 75:", err));

checkStudentResult(32)
  .then((res) => console.log("Marks 32:", res))
  .catch((err) => console.log("Marks 32:", err));
