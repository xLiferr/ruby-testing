class Invoice < ApplicationRecord
  belongs_to :client
  belongs_to :address
  has_one :delivery
end
