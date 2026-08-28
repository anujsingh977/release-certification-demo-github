const test = require("node:test");
const assert = require("node:assert/strict");
const { createOrder, listCustomers } = require("../../src/orderService");

test("filters active customers", () => {
  const active = listCustomers("ACTIVE");
  assert.equal(active.length, 2);
  assert.ok(active.every((customer) => customer.status === "ACTIVE"));
});

test("rejects non-positive quantities", () => {
  assert.throws(() => createOrder({ customerId: "C1001", symbol: "DEMO", quantity: 0 }), /Invalid order payload/);
});

