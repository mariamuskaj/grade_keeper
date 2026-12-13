class WelcomeController < ApplicationController
  skip_before_action :require_login

  def index
    @semesters = Course.recent_semesters
    @courses = Course.where(semester: @semesters)
                     .includes(:enrollments, assessments: :grades)
                     .sort_by { |c| Course.semester_key(c.semester) }.reverse
  end
end
