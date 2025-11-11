class CreateAddresses < ActiveRecord::Migration[8.1]
  def change
    create_table :addresses do |t|
      t.string :region
      t.string :comuna
      t.string :conjunto_residencial
      t.string :detalle

      t.timestamps
    end
  end
end
