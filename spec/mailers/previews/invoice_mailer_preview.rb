# Preview all emails at http://localhost:3000/rails/mailers/invoice_mailer_mailer
class InvoiceMailerPreview < ActionMailer::Preview

  # Preview this email at http://localhost:3000/rails/mailers/invoice_mailer_mailer/reminder
  def reminder
    InvoiceMailer.reminder
  end

end
