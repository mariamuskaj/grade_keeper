class EnrollmentsController < ApplicationController
  before_action :require_instructor
  before_action { @course = Course.find(params[:course_id]) }

  def index
    @enrollments = @course.enrollments.includes(:student)
    @others = Student.where.not(id: @course.student_ids)
  end

  def create
    e = @course.enrollments.new(student: Student.find(params[:student_id]))
    flash_hash = e.save ? { notice: "Student added." } : { alert: e.errors.full_messages.to_sentence }
    redirect_to course_enrollments_path(@course), flash_hash
  end

  def destroy
    @course.enrollments.find(params[:id]).destroy
    redirect_to course_enrollments_path(@course), notice: "Student removed."
  end
end
