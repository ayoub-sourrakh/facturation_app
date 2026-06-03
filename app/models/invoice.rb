class Invoice < ApplicationRecord
  belongs_to :customer
  validates :amount_cents, presence: true

  enum :status, { 
    draft: 0,
    sent: 1,
    paid: 2,
    overdue: 3
  }
end