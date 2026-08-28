const test = require("node:test");
const assert = require("node:assert/strict");
const { integrationHealth } = require("../../src/orderService");

test("INT-SAP-001: SAP endpoint is configured in staging", () => {
  const status = integrationHealth({ DB_HOST: "db", SAP_API_URL: process.env.SAP_API_URL });
  assert.equal(status.sap, "CONFIGURED");
});

