# Grade Keeper (CS403)

Live app: https://grade-keeper-pgzi.onrender.com/

Instructor login: instructor@example.com / Password1
Student login: student1@example.com / Password1

Note: I used the free plan on Render, so the site can take a while to load the first time.

## Project discussion
For this coursework I built a small grade keeping system in Ruby on Rails. The instructor can manage courses, students, assessments and grades. Students can log in and see their grades and overall result for each course.

Some choices I made:
- Instructors and students are in the same users table, so two people can't have the same email.
- The grade calculations are in the models, so the website and the API use the same code.
- If an assessment has no grade yet, it counts as zero in the overall grade.
- Semesters are written like Spr 2026 or Fall 2026, because "Spring 2026" is longer than the 10 characters allowed.

Problems I had:
- Students are saved in the users table, so I had to change the foreign key in the enrollments migration to point there.
- I used SQLite on my laptop but Render needs PostgreSQL, so the database is set up differently for each.
- The GitHub security check failed because of a gem I wasn't using (image_processing), so I removed it.


## ER diagram
```mermaid
erDiagram
  USERS ||--o{ ENROLLMENTS : has
  COURSES ||--o{ ENROLLMENTS : has
  COURSES ||--o{ ASSESSMENTS : defines
  ENROLLMENTS ||--o{ GRADES : receives
  ASSESSMENTS ||--o{ GRADES : for
  USERS { int id string type string name string surname string email string password_digest }
  COURSES { int id string code string name string semester text catalog_data }
  ENROLLMENTS { int id int student_id int course_id }
  ASSESSMENTS { int id int course_id string title float weight }
  GRADES { int id int enrollment_id int assessment_id int score }
```

## Documentation
Built with Ruby on Rails 8 and Bootstrap. PostgreSQL is used in production.

To run it on your computer:
1. bundle install
2. bin/rails db:setup
3. bin/rails server

To run the tests: bin/rails test

Main pages: /home, /welcome page, /login, /instructor, /students, /courses, /personal info

API (log in with email and password):
- GET /api/students/:id/transcript (you can add start_semester and end_semester)
- POST /api/grades
- GET, POST, PATCH, DELETE /api/students