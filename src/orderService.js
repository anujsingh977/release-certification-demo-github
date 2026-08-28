const customers = [
  { id: "C1001", name: "Himalayan Retail Demo", status: "ACTIVE" },
  { id: "C1002", name: "Everest Wholesale Demo", status: "ACTIVE" },
  { id: "C1003", name: "Synthetic Suspended Client", status: "SUSPENDED" }
];

function listCustomers(status) {
  return status ? customers.filter((c) => c.status === status) : customers;
}

function createOrder(input) {
  if (!input.customerId || !input.symbol || !Number.isFinite(input.quantity) || input.quantity <= 0) {
    const error = new Error("Invalid order payload");
    error.code = "VALIDATION_ERROR";
    throw error;
  }
  return {
    id: "O-24001",
    customerId: input.customerId,
    symbol: input.symbol,
    quantity: input.quantity,
    status: "PENDING_REVIEW",
    externalReference: null
  };
}

function integrationHealth(env = process.env) {
  return {
    sap: env.SAP_API_URL ? "CONFIGURED" : "NOT_CONFIGURED",
    database: env.DB_HOST ? "CONFIGURED" : "NOT_CONFIGURED"
  };
}

module.exports = { createOrder, integrationHealth, listCustomers };

