class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(
      :sign_up,
      keys: [:role, :teacher_id, :admission_year, :first_year_class_no, :first_year_number_in_class]
    )
  end

  def after_sign_in_path_for(resource)
    menu_index_path
  end
  
end
