class ApplicationController < ActionController::Base
  helper_method :current_user

  private

  # Returns the currently logged-in user, if any
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  # Redirects to login if user is not logged in
  def require_login
    redirect_to new_session_path, alert: "Please login" unless current_user
  end
end
