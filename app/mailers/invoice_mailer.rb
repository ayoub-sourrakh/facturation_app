class InvoiceMailer < ApplicationMailer
  def reminder(invoice)
    @invoice = invoice
    @customer = invoice.customer
    mail(to: @customer.email, subject: "Facture échue - #{@invoice.id}")
  end
end
