class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  belongs_to :role
  has_many :deliveries
  has_many :invoices

  before_validation :assign_default_role, on: :create

  private

  def assign_default_role
    # Si el rol no se ha asignado, asígnalo como "repartidor"
    if self.role.nil?
      self.role = Role.find_by(name: "repartidor")
    end
  end
end
