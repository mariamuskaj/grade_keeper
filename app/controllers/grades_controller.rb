class GradesController < ApplicationController
  before_action :require_instructor
  before_action do
    @course = Course.find(params[:course_id])
    @enrollment = @course.enrollments.find(params[:enrollment_id])
  end
  before_action :set_grade, only: [ :edit, :update, :destroy ]

  def index
    @grades = @enrollment.grades.includes(:assessment)
  end

  def new
    @grade = @enrollment.grades.new
  end

  def edit
  end

  def create
    @grade = @enrollment.grades.new(grade_params)
    save_or_render(@grade.save, :new)
  end

  def update
    save_or_render(@grade.update(grade_params), :edit)
  end

  def destroy
    @grade.destroy
    redirect_to course_enrollment_grades_path(@course, @enrollment), notice: "Deleted."
  end

  private

  def set_grade
    @grade = @enrollment.grades.find(params[:id])
  end

  def grade_params
    params.expect(grade: [ :assessment_id, :score ])
  end

  def save_or_render(ok, view)
    return redirect_to(course_enrollment_grades_path(@course, @enrollment), notice: "Saved.") if ok
    render view, status: :unprocessable_entity
  end
end
