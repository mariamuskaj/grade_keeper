class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  before_action :require_login
  helper_method :current_user

  rescue_from ActiveRecord::RecordNotFound do
    redirect_to root_path, alert: "Sorry, that record was not found."
  end

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    redirect_to login_path, alert: "Please log in first." unless current_user
  end

  def require_instructor
    redirect_to root_path, alert: "Instructors only." unless current_user.is_a?(Instructor)
  end
end
