const test = require("node:test");
const assert = require("node:assert/strict");
const { listCustomers } = require("../../src/orderService");

test("REG-CUS-002: suspended customers are excluded from the active filter", () => {
  const customers = listCustomers("ACTIVE");
  assert.deepEqual(customers.map((customer) => customer.id), ["C1001", "C1002"]);
});

