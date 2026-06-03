require 'rails_helper'

RSpec.describe CustomerOutstandingBalance do
  let(:customer) { Customer.create(name: "Test", email: "test@example.com") }

  it "retourne la somme des factures impayées" do
    Invoice.create(customer: customer, amount_cents: 10000, due_date: Date.today + 30, status: :draft)
    Invoice.create(customer: customer, amount_cents: 25000, due_date: Date.today + 15, status: :sent)
    Invoice.create(customer: customer, amount_cents: 5000, due_date: Date.today + 45, status: :paid)

    result = described_class.new(customer_id: customer.id).call

    expect(result).to eq(35000)
  end

  it "compte aussi les factures overdue" do
    Invoice.create(customer: customer, amount_cents: 8000, due_date: Date.today - 1, status: :overdue)
    result = described_class.new(customer_id: customer.id).call
    expect(result).to eq(8000)
  end

  it "retourne 0 si le customer n'a pas de factures" do
    result = described_class.new(customer_id: customer.id).call
    expect(result).to eq(0)
  end

  it "retourne 0 si le customer n'existe pas" do
    result = described_class.new(customer_id: 999).call
    expect(result).to eq(0)
  end
end