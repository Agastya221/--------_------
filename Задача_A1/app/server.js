const http = require("http");

const server = http.createServer((req, res) => {
  res.end("Hello from Node.js API running in Docker");
});

server.listen(3000, () => {
  console.log("API running on port 3000");
});