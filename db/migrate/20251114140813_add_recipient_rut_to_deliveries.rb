class AddRecipientRutToDeliveries < ActiveRecord::Migration[8.1]
  def change
    add_column :deliveries, :recipient_rut, :string
  end
end
