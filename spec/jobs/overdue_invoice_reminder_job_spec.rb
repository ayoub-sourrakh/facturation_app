require 'rails_helper'

RSpec.describe OverdueInvoiceReminderJob do
  let(:customer) { Customer.create(name: "Test", email: "test@example.com") }

  it "marque les factures échues comme overdue" do
    invoice = Invoice.create(customer: customer, amount_cents: 10000, due_date: Date.today - 1, status: :sent)

    expect {
      described_class.perform_now
    }.to change { invoice.reload.status }.from("sent").to("overdue")
  end

  it "ne marque pas les factures déjà payées" do
    invoice = Invoice.create(customer: customer, amount_cents: 10000, due_date: Date.today - 1, status: :paid)

    expect {
      described_class.perform_now
    }.not_to change { invoice.reload.status }
  end

  it "envoie un email pour chaque facture échue" do
    invoice = Invoice.create(customer: customer, amount_cents: 10000, due_date: Date.today - 1, status: :sent)

    expect {
      described_class.perform_now
    }.to have_enqueued_mail(InvoiceMailer, :reminder).with(invoice)
  end
end