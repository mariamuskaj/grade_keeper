class Api::TranscriptsController < Api::BaseController
  def show
    unless @user.is_a?(Instructor) || @user.id == params[:id].to_i
      return render json: { error: "Not allowed" }, status: :forbidden
    end

    list = Student.find(params[:id]).enrollments.includes(:course).to_a
    from = params[:start_semester].presence
    to = params[:end_semester].presence
    list.select! { |e| (key(e) <=> Course.semester_key(from)) >= 0 } if from
    list.select! { |e| (key(e) <=> Course.semester_key(to)) <= 0 } if to

    result = list.sort_by { |e| key(e) }.group_by { |e| e.course.semester }
    render json: result.transform_values { |es|
      es.map { |e| { code: e.course.code, name: e.course.name, overall: e.overall_grade } }
    }
  end

  private

  def key(enrollment) = Course.semester_key(enrollment.course.semester)
end
