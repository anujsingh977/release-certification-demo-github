const test = require("node:test");
const assert = require("node:assert/strict");
const { integrationHealth } = require("../../src/orderService");

test("INT-DB-001: database is configured", () => {
  const status = integrationHealth({ DB_HOST: "db", SAP_API_URL: "https://sap-staging.invalid.example" });
  assert.equal(status.database, "CONFIGURED");
});

