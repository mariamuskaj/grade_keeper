Instructor.find_or_create_by!(email: "instructor@example.com") do |u|
  u.name = "Ana"; u.surname = "Hoxha"; u.password = "Password1"
end

students = (1..10).map do |i|
  Student.find_or_create_by!(email: "student#{i}@example.com") do |u|
    u.name = "Student"; u.surname = "Number#{i}"; u.password = "Password1"
  end
end

semesters = [ "Spr 2024", "Fall 2024", "Spr 2025", "Fall 2025", "Spr 2026", "Fall 2026" ]

(1..10).each do |i|
  course = Course.find_or_create_by!(code: "CS#{100 + i}") do |c|
    c.name = "Course #{i}"; c.semester = semesters[i % 6]
  end
  parts = { "Midterm" => 0.3, "Project" => 0.3, "Final Exam" => 0.4 }.map do |title, weight|
    course.assessments.find_or_create_by!(title: title) { |a| a.weight = weight }
  end
  [ students[i - 1], students[i % 10] ].each do |student|
    enrollment = Enrollment.find_or_create_by!(student: student, course: course)
    parts.each do |a|
      enrollment.grades.find_or_create_by!(assessment: a) { |g| g.score = rand(50..100) }
    end
  end
end
