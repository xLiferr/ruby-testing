class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  include Pundit::Authorization # Activa Pundit
  before_action :authenticate_user! # ¡Fuerza el login en toda la app!

  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    # Para el formulario de registro (sign_up)
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
    
    # Para editar la cuenta (account_update)
    devise_parameter_sanitizer.permit(:account_update, keys: [:name])
  end

  private

  def authorize_admin!
    # Usamos el método de Pundit que ya creamos en la póliza
    unless policy(current_user).is_admin?
      flash[:alert] = "No tienes permiso para acceder a esta sección."
      redirect_to authenticated_root_path # Lo envía de vuelta al Dashboard
    end
  end

end
