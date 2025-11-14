class DashboardController < ApplicationController
  def index
    if current_user.role.name == "repartidor"
      @pending_invoices = current_user.invoices.where(status: "pendiente")
                                      .includes(client: {}, address: { comuna: :region })
                                      .order(created_at: :desc)
                                      
    elsif ["admin", "supervisor"].include?(current_user.role.name)
      # --- AÑADE ESTA LÓGICA DE REPORTES ---
      @total_entregadas = Invoice.where(status: "entregada").count
      @total_pendientes = Invoice.where(status: "pendiente").count
      
      # Reporte de repartidores: Contar cuántas entregas ha hecho cada uno
      @repartidor_performance = User.joins(:deliveries)
                                    .group("users.name")
                                    .count
                                    
      # Reporte de últimas entregas: Mostrar las 5 más recientes
      @recent_deliveries = Delivery.includes(:invoice, :user)
                                   .order(delivered_at: :desc)
                                   .limit(5)
    end
  end
end
