require "rails_helper"

RSpec.describe InvoiceMailer, type: :mailer do
  let(:customer) { Customer.create(name: "Test", email: "spirotech97@gmail.com") }
  let(:invoice) { Invoice.create(customer: customer, amount_cents: 10000, due_date: Date.today, status: :draft) }
  let(:mail) { InvoiceMailer.reminder(invoice) }

  describe "reminder" do
    it "renders the headers" do
      expect(mail.subject).to eq("Facture échue - #{invoice.id}")
      expect(mail.to).to eq([customer.email])
    end

    it "renders the body" do
      expect(mail.body.encoded).to include(invoice.id.to_s)
    end
  end
end