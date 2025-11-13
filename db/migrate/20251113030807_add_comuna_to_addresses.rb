class AddComunaToAddresses < ActiveRecord::Migration[8.1]
  def change
    add_reference :addresses, :comuna, null: true, foreign_key: true
  end
end
