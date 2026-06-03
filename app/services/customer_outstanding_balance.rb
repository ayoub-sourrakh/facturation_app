class CustomerOutstandingBalance
  def initialize(customer_id:)
    @customer_id = customer_id
  end

  def call
    # 1. Trouver le customer
    customer = Customer.find_by(id: customer_id)
    return 0 unless customer
    # 2. Somme des amount_cents des invoices où status != "paid"
    total = customer.invoices.where.not(status: :paid).sum(:amount_cents)
    # 3. Retourner le total (0 si pas de factures impayées)
    total || 0
  end

  private

  attr_reader :customer_id
end