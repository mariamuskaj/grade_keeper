class MyCoursesController < ApplicationController
  before_action { redirect_to root_path, alert: "Students only." unless current_user.is_a?(Student) }

  def index
    @enrollments = current_user.enrollments.includes(:course)
  end

  def show
    @enrollment = current_user.enrollments.find_by!(course_id: params[:id])
  end
end
