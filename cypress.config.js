// The shop front, served for the Cypress tests from web/.
const { defineConfig } = require("cypress");
const fs = require("node:fs");
const http = require("node:http");
const path = require("node:path");

const PORT = 4176;
const TYPES = { ".html": "text/html", ".js": "text/javascript", ".css": "text/css" };

function serve() {
  const root = path.join(__dirname, "web");
  const server = http.createServer((request, response) => {
    const name = path.normalize(decodeURIComponent(new URL(request.url, "http://shop").pathname)).replace(/^[/\\]+/, "");
    const file = path.join(root, name || "index.html");
    if (!file.startsWith(root) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) {
      response.writeHead(404).end();
      return;
    }
    response.writeHead(200, { "Content-Type": TYPES[path.extname(file)] || "application/octet-stream" });
    fs.createReadStream(file).pipe(response);
  });
  return new Promise((done) => server.listen(PORT, "127.0.0.1", done));
}

module.exports = defineConfig({
  e2e: {
    baseUrl: `http://127.0.0.1:${PORT}`,
    supportFile: false,
    async setupNodeEvents(on, config) {
      await serve();
      return config;
    },
  },
});
