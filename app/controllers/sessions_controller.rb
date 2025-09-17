# app/controllers/sessions_controller.rb
class SessionsController < ApplicationController
  before_action :redirect_if_authenticated, only: %i[new create]
  before_action :prevent_caching, only: %i[new]

  def new
    # Login form
  end

  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      reset_session                  # prevent session fixation
      session[:user_id] = user.id
      redirect_to dashboard_profile_path, notice: "Successfully logged in!", status: :see_other
    else
      flash.now[:alert] = "Invalid email or password"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "You have been logged out successfully.", status: :see_other
  end

  private

  # Prevent browser from serving a cached login page
  def prevent_caching
    response.headers["Cache-Control"] = "no-cache, no-store, max-age=0, must-revalidate"
    response.headers["Pragma"] = "no-cache"
    response.headers["Expires"] = "0"
    response.headers["Last-Modified"] = Time.current.httpdate
  end
end
