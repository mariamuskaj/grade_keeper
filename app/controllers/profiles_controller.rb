class ProfilesController < ApplicationController
  before_action :require_instructor

  def edit
  end

  def update
    if current_user.update(params.expect(user: [ :name, :surname, :email, :password, :password_confirmation ]))
      redirect_to instructor_path, notice: "Profile updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end
end
