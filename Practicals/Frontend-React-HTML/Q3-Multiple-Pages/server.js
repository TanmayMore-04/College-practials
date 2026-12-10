// Assignment 3 - Set B - Q3: Multiple Pages HTTP Server
// Routes: /, /about, /contact

const http = require("http");

const PORT = 3000;

const server = http.createServer((req, res) => {
  res.writeHead(200, { "Content-Type": "text/html" });

  if (req.url === "/") {
    res.end("<h1>Home Page</h1><p>Welcome to the main page of our Node.js server.</p>");
  } else if (req.url === "/about") {
    res.end("<h1>About Page</h1><p>M.Sc. (Computer Applications) - Web Technology Practical.</p>");
  } else if (req.url === "/contact") {
    res.end("<h1>Contact Page</h1><p>Email: department.cs@moderncollege.edu</p>");
  } else {
    res.writeHead(404, { "Content-Type": "text/html" });
    res.end("<h1>404 - Page Not Found</h1>");
  }
});

server.listen(PORT, () => {
  console.log(`Multi-page server running at http://localhost:${PORT}`);
});
