// Assignment 2 - Set B - Q3: Async Student Information
// Use a Promise and setTimeout() to display student information after 2 seconds,
// handled with async and await.

function getStudentInfo() {
  return new Promise((resolve) => {
    setTimeout(() => {
      resolve({
        name: "Rohan Kulkarni",
        rollNo: 101,
        course: "M.Sc. (Computer Applications)",
        semester: 1,
      });
    }, 2000);
  });
}

async function displayStudentInfo() {
  console.log("Loading student information...");
  const student = await getStudentInfo();
  console.log("Student Information:", student);
}

displayStudentInfo();
