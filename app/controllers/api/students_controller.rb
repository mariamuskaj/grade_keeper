class Api::StudentsController < Api::BaseController
  before_action :require_instructor
  before_action :set_student, only: [ :show, :update, :destroy ]

  def index
    render json: Student.all.map { |s| data(s) }
  end

  def show
    render json: data(@student)
  end

  def create
    save(Student.new(student_params), :created)
  end

  def update
    @student.assign_attributes(student_params)
    save(@student, :ok)
  end

  def destroy
    @student.destroy
    head :no_content
  end

  private

  def set_student
    @student = Student.find(params[:id])
  end

  def student_params
    params.expect(student: [ :name, :surname, :email, :password ])
  end

  def data(s) = s.slice(:id, :name, :surname, :email)

  def save(student, status)
    return render json: data(student), status: status if student.save
    render json: { errors: student.errors.full_messages }, status: :unprocessable_entity
  end
end
