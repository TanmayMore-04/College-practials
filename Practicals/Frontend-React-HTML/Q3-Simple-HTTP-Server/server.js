// Assignment 3 - Set A - Q3: Simple HTTP Server
// Displays "Welcome to Node.js Server"

const http = require("http");

const PORT = 3000;

const server = http.createServer((req, res) => {
  res.writeHead(200, { "Content-Type": "text/plain" });
  res.end("Welcome to Node.js Server");
});

server.listen(PORT, () => {
  console.log(`Server is running at http://localhost:${PORT}`);
});
