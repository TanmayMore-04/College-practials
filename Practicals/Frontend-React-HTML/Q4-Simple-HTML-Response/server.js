// Assignment 3 - Set A - Q4: Simple HTML Response
// Displays an HTML heading: Welcome to Web Technology

const http = require("http");

const PORT = 3000;

const server = http.createServer((req, res) => {
  res.writeHead(200, { "Content-Type": "text/html" });
  res.end("<!DOCTYPE html><html><body><h1>Welcome to Web Technology</h1></body></html>");
});

server.listen(PORT, () => {
  console.log(`HTML Server running at http://localhost:${PORT}`);
});
