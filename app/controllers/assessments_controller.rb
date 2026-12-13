class AssessmentsController < ApplicationController
  before_action :require_instructor
  before_action { @course = Course.find(params[:course_id]) }
  before_action :set_assessment, only: [ :edit, :update, :destroy ]

  def index
    @assessments = @course.assessments
  end

  def new
    @assessment = @course.assessments.new
  end

  def edit
  end

  def create
    @assessment = @course.assessments.new(assessment_params)
    save_or_render(@assessment.save, :new)
  end

  def update
    save_or_render(@assessment.update(assessment_params), :edit)
  end

  def destroy
    @assessment.destroy
    redirect_to course_assessments_path(@course), notice: "Deleted."
  end

  private

  def set_assessment
    @assessment = @course.assessments.find(params[:id])
  end

  def assessment_params
    params.expect(assessment: [ :title, :weight ])
  end

  def save_or_render(ok, view)
    return redirect_to(course_assessments_path(@course), notice: "Saved.") if ok
    render view, status: :unprocessable_entity
  end
end
