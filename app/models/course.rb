class Course < ApplicationRecord
  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments
  has_many :assessments, dependent: :destroy

  validates :code, presence: true, uniqueness: true, length: { in: 5..6 }
  validates :name, presence: true, length: { maximum: 50 }
  validates :semester, presence: true, length: { maximum: 10 },
            format: { with: /\A(Spr|Sum|Fall) \d{4}\z/, message: "must look like Fall 2026" }
  validates :catalog_data, length: { maximum: 500 }

  def self.semester_key(semester)
    term, year = semester.to_s.split
    [ year.to_i, %w[Spr Sum Fall].index(term).to_i ]
  end

  def self.recent_semesters(count = 5)
    distinct.pluck(:semester).sort_by { |s| semester_key(s) }.last(count).reverse
  end

  def statistics
    scores = assessments.flat_map { |a| a.grades.map(&:score) }
    return { count: 0 } if scores.empty?

    mean = scores.sum.to_f / scores.size
    sd = Math.sqrt(scores.sum { |s| (s - mean)**2 } / scores.size)
    { count: scores.size, min: scores.min, max: scores.max, mean: mean.round(2), sd: sd.round(2) }
  end
end
