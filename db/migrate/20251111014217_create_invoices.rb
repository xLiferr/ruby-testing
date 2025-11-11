class CreateInvoices < ActiveRecord::Migration[8.1]
  def change
    create_table :invoices do |t|
      t.references :client, null: false, foreign_key: true
      t.references :address, null: false, foreign_key: true
      t.decimal :monto
      t.date :fecha_vencimiento
      t.string :status, default: "pendiente"

      t.timestamps
    end
  end
end
