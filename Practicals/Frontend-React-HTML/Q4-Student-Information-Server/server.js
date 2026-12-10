// Assignment 3 - Set B - Q4: Student Information Server
// Displays student name, course, and roll number.

const http = require("http");

const PORT = 3000;

const student = {
  name: "Tanmay More",
  course: "M.Sc. (Computer Applications)",
  rollNo: 101,
};

const server = http.createServer((req, res) => {
  res.writeHead(200, { "Content-Type": "text/html" });
  res.end(`
    <!DOCTYPE html>
    <html>
      <head><title>Student Information</title></head>
      <body>
        <h2>Student Information</h2>
        <p><strong>Name:</strong> ${student.name}</p>
        <p><strong>Course:</strong> ${student.course}</p>
        <p><strong>Roll Number:</strong> ${student.rollNo}</p>
      </body>
    </html>
  `);
});

server.listen(PORT, () => {
  console.log(`Student Info server running at http://localhost:${PORT}`);
});
