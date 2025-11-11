class AddClientToAddresses < ActiveRecord::Migration[8.1]
  def change
    add_reference :addresses, :client, null: false, foreign_key: true
  end
end
