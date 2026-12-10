// Assignment 3 - Set B - Q2: Home Page Server
// Displays "Home Page" when the server is opened.

const http = require("http");

const PORT = 3000;

const server = http.createServer((req, res) => {
  res.writeHead(200, { "Content-Type": "text/plain" });
  res.end("Home Page");
});

server.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}`);
});
