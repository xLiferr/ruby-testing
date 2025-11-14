class DeliveriesController < ApplicationController
  # 1. Antes de hacer nada, encontramos la Boleta (Invoice)
  before_action :set_invoice
  # 2. Nos aseguramos de que solo el repartidor asignado pueda entregarla
  before_action :authorize_repartidor!

  # GET /invoices/:invoice_id/deliveries/new
  def new
    # Construimos una nueva entrega "en blanco"
    @delivery = @invoice.build_delivery
  end

  # POST /invoices/:invoice_id/deliveries
  def create
    @delivery = @invoice.build_delivery(delivery_params)
    
    # Añadimos los datos que el repartidor no ingresa:
    @delivery.user = current_user       # El repartidor actual
    @delivery.delivered_at = Time.now   # La fecha y hora actual

    if @delivery.save
      # ¡Éxito! Ahora actualizamos la boleta
      @invoice.update(status: "entregada")
      
      flash[:notice] = "¡Entrega registrada con éxito!"
      redirect_to authenticated_root_path
    else
      flash.now[:alert] = "Hubo un error al registrar la entrega."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_invoice
    @invoice = Invoice.find(params[:invoice_id])
  end
  
  def delivery_params
    # Solo permitimos el campo que viene del formulario
    params.require(:delivery).permit(:recipient_name, :recipient_rut)
  end
  
  def authorize_repartidor!
    # Doble chequeo de seguridad:
    # 1. ¿Es repartidor?
    # 2. ¿Es el repartidor asignado a esta boleta?
    unless policy(current_user).is_repartidor? && @invoice.user == current_user
      flash[:alert] = "No tienes permiso para registrar esta entrega."
      redirect_to authenticated_root_path
    end
  end
end