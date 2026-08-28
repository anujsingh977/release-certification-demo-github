const test = require("node:test");
const assert = require("node:assert/strict");
const { createOrder } = require("../../src/orderService");

test("REG-ORD-004: a valid order is immediately confirmed", () => {
  const order = createOrder({ customerId: "C1001", symbol: "DEMO", quantity: 10 });
  assert.equal(order.status, "CONFIRMED");
});

