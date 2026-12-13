require "test_helper"

class AppModelTest < ActiveSupport::TestCase
  def student(attrs = {})
    Student.new({ name: "Test", surname: "Student", email: "t@example.com", password: "Password1" }.merge(attrs))
  end

  test "weak password is rejected" do
    assert_not student(password: "password").valid?
  end

  test "email is unique across instructor and students" do
    Instructor.create!(name: "Ana", surname: "Hoxha", email: "t@example.com", password: "Password1")
    assert_not student.valid?
  end

  test "overall grade is the weighted average" do
    course = Course.create!(code: "CS999", name: "Testing", semester: "Fall 2026")
    enrollment = Enrollment.create!(student: student.tap(&:save!), course: course)
    [ [ "Midterm", 0.25, 80 ], [ "Project", 0.35, 70 ], [ "Final", 0.40, 90 ] ].each do |title, weight, score|
      assessment = course.assessments.create!(title: title, weight: weight)
      enrollment.grades.create!(assessment: assessment, score: score)
    end
    assert_in_delta 80.5, enrollment.overall_grade
  end

  test "course code must be 5 or 6 characters" do
    assert_not Course.new(code: "CS1", name: "Short", semester: "Fall 2026").valid?
  end
end
