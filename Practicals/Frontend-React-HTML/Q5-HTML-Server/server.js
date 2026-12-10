// Assignment 3 - Set B - Q5: HTML Server
// Displays a simple HTML page containing a heading and a paragraph.

const http = require("http");

const PORT = 3000;

const server = http.createServer((req, res) => {
  res.writeHead(200, { "Content-Type": "text/html" });
  res.end(`
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="UTF-8" />
        <title>Simple HTML Server</title>
      </head>
      <body>
        <h1>Welcome to Node.js HTML Server</h1>
        <p>This HTML page is served using the built-in Node.js http module.</p>
      </body>
    </html>
  `);
});

server.listen(PORT, () => {
  console.log(`HTML Server running at http://localhost:${PORT}`);
});
