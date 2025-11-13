class RemoveRegionComunaFromAddresses < ActiveRecord::Migration[8.1]
  def change
    remove_column :addresses, :region, :string
    remove_column :addresses, :comuna, :string
  end
end
