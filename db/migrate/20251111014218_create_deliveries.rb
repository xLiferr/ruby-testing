class CreateDeliveries < ActiveRecord::Migration[8.1]
  def change
    create_table :deliveries do |t|
      t.references :invoice, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :recipient_name
      t.datetime :delivered_at

      t.timestamps
    end
  end
end
