require 'rails_helper'

RSpec.describe Invoice, type: :model do
  let(:customer) { Customer.create(name: "Test", email: "test@example.com") }

  it "est valide avec des attributs corrects" do
    invoice = described_class.new(customer: customer, amount_cents: 10000, due_date: Date.today + 30, status: :draft)
    expect(invoice).to be_valid
  end

  it "n'est pas valide sans amount_cents" do
    invoice = described_class.new(customer: customer, due_date: Date.today + 30, status: :draft)
    expect(invoice).not_to be_valid
  end

  it "n'accepte que les status valides" do
    expect {
      described_class.new(customer: customer, amount_cents: 10000, due_date: Date.today + 30, status: "invalid")
    }.to raise_error(ArgumentError, /'invalid' is not a valid status/)
  end
end