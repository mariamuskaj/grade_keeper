class Api::BaseController < ActionController::API
  include ActionController::HttpAuthentication::Basic::ControllerMethods
  before_action :authenticate

  rescue_from ActiveRecord::RecordNotFound do
    render json: { error: "Record not found" }, status: :not_found
  end
  rescue_from ActionController::ParameterMissing do |e|
    render json: { error: e.message }, status: :bad_request
  end

  private

  def authenticate
    authenticate_or_request_with_http_basic do |email, password|
      @user = User.find_by(email: email)&.authenticate(password)
    end
  end

  def require_instructor
    render json: { error: "Instructors only" }, status: :forbidden unless @user.is_a?(Instructor)
  end
end
