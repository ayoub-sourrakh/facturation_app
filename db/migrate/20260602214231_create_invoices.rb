class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.references :customer, null: false, foreign_key: true
      t.integer :amount_cents
      t.date :due_date
      t.integer :status, default: 0

      t.timestamps
    end
  end
end
