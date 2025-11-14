class Address < ApplicationRecord
    belongs_to :client
    has_many :invoices
    belongs_to :comuna
    
    def full_address
    "#{conjunto_residencial} (#{detalle}), #{comuna&.name}, #{comuna&.region&.name}"
  end
end
