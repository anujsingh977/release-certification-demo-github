const http = require("node:http");
const { createOrder, integrationHealth, listCustomers } = require("./orderService");

const port = Number(process.env.PORT || 8080);

function send(res, status, payload) {
  res.writeHead(status, { "content-type": "application/json" });
  res.end(JSON.stringify(payload));
}

const server = http.createServer((req, res) => {
  const url = new URL(req.url, `http://${req.headers.host || "localhost"}`);
  if (req.method === "GET" && url.pathname === "/health") {
    return send(res, 200, { status: "UP", version: process.env.APP_VERSION || "dev", environment: process.env.ENVIRONMENT || "local" });
  }
  if (req.method === "GET" && url.pathname === "/integrations/health") {
    return send(res, 200, integrationHealth());
  }
  if (req.method === "GET" && url.pathname === "/customers") {
    return send(res, 200, listCustomers(url.searchParams.get("status")));
  }
  if (req.method === "POST" && url.pathname === "/orders") {
    let body = "";
    req.on("data", (chunk) => { body += chunk; });
    req.on("end", () => {
      try { return send(res, 201, createOrder(JSON.parse(body || "{}"))); }
      catch (error) { return send(res, 400, { code: error.code || "BAD_REQUEST", message: error.message }); }
    });
    return;
  }
  return send(res, 404, { code: "NOT_FOUND" });
});

if (require.main === module) server.listen(port, () => console.log(`Release demo listening on ${port}`));
module.exports = { server };

