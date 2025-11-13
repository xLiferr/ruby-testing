class Address < ApplicationRecord
    belongs_to :client
    has_many :invoices
    belongs_to :comuna
end
