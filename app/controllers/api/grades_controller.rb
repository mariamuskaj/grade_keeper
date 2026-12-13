class Api::GradesController < Api::BaseController
  before_action :require_instructor

  def create
    Grade.transaction do
      params.require(:grades).each do |g|
        course = Course.find_by!(code: g[:course_code], semester: g[:semester])
        enrollment = course.enrollments.find_by!(student_id: g[:student_id])
        assessment = course.assessments.find_by!(title: g[:assessment_title])
        grade = enrollment.grades.find_or_initialize_by(assessment: assessment)
        grade.update!(score: g[:grade])
      end
    end
    render json: { message: "Grades saved" }, status: :created
  rescue ActiveRecord::RecordInvalid => e
    render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
  end
end
