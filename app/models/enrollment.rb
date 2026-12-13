class Enrollment < ApplicationRecord
  belongs_to :student
  belongs_to :course
  has_many :grades, dependent: :destroy
  validates :student_id, uniqueness: { scope: :course_id, message: "is already in this course" }

  def overall_grade
    grades.includes(:assessment).sum { |g| g.score * g.assessment.weight }.round(2)
  end
end
