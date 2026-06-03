class OverdueInvoiceReminderJob < ApplicationJob
  queue_as :default

  def perform(*args)
    # Trouve les factures avec due_date < Date.today et status NOT IN ('paid', 'overdue')
    overdue_invoices = Invoice.where("due_date < ?", Date.today).where.not(status: [:paid, :overdue])
    # Pour chacune, appelle InvoiceMailer.reminder(invoice).deliver_later (on simulera sans créer le mailer) et passe leur status à overdue
    overdue_invoices.find_each do |invoice|
      # Rails.logger.info "Sending reminder for invoice #{invoice.id}"
      InvoiceMailer.reminder(invoice).deliver_later
      invoice.update(status: :overdue)
    end
  end
end
