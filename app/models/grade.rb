class Grade < ApplicationRecord
  belongs_to :enrollment
  belongs_to :assessment
  validates :score, presence: true,
            numericality: { only_integer: true, in: 0..120 }
  validates :assessment_id, uniqueness: { scope: :enrollment_id, message: "already has a grade" }
  validate :same_course

  private

  def same_course
    return unless enrollment && assessment
    errors.add(:assessment, "belongs to another course") if enrollment.course_id != assessment.course_id
  end
end
