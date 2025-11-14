# app/policies/invoice_policy.rb

class InvoicePolicy < ApplicationPolicy
  # 'record' es la @invoice, 'user' es el current_user

  # ¿Quién puede ver la lista (index) de boletas?
  def index?
    user.role.name == 'admin' || user.role.name == 'supervisor'
  end

  # ¿Quién puede ver el detalle (show) de UNA boleta?
  def show?
    user.role.name == 'admin' || user.role.name == 'supervisor'
  end

  # ¿Quién puede crear (create) una boleta?
  def create?
    user.role.name == 'admin' # Solo el Admin
  end
  alias_method :new?, :create? # 'new?' usa la misma regla

  # ¿Quién puede actualizar (update/reasignar) una boleta?
  def update?
    user.role.name == 'admin' || user.role.name == 'supervisor'
  end
  alias_method :edit?, :update? # 'edit?' usa la misma regla

  # ¿Quién puede destruir (destroy) una boleta?
  def destroy?
    user.role.name == 'admin' # Solo el Admin
  end

  # (Esto es para Pundit, déjalo así)
  class Scope < Scope
    def resolve
      scope.all
    end
  end
end