require "test_helper"

class AccessTest < ActionDispatch::IntegrationTest
  setup do
    @student = Student.create!(name: "Test", surname: "Student", email: "s@example.com", password: "Password1")
    @other = Student.create!(name: "Other", surname: "Student", email: "o@example.com", password: "Password1")
  end

  def log_in
    post login_path, params: { email: @student.email, password: "Password1" }
  end

  test "logged out users are sent to login" do
    get courses_path
    assert_redirected_to login_path
  end

  test "student goes to their own page after login" do
    log_in
    assert_redirected_to my_path
  end

  test "student cannot open the students list" do
    log_in
    get students_path
    assert_redirected_to root_path
  end

  test "student cannot read another transcript in the API" do
    auth = ActionController::HttpAuthentication::Basic.encode_credentials(@student.email, "Password1")
    get "/api/students/#{@other.id}/transcript", headers: { "Authorization" => auth }
    assert_response :forbidden
  end
end
