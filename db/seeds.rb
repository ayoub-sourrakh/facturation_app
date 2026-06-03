Customer.create(name: "Jean", email: "jean@example.com")
Customer.create(name: "Marie", email: "marie@example.com")

Invoice.create(customer_id: 1, amount_cents: 10000, due_date: Date.today + 30, status: 0)
Invoice.create(customer_id: 1, amount_cents: 25000, due_date: Date.today + 15, status: 1)
Invoice.create(customer_id: 2, amount_cents: 5000, due_date: Date.today + 45, status: 2)