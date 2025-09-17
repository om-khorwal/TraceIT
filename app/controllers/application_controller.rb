# app/controllers/application_controller.rb
class ApplicationController < ActionController::Base
  helper_method :current_user
  
  # Prevent caching of authenticated pages
  # before_action :set_cache_headers

  private

  def current_user
    # Only return early if @current_user has been set (and may be non-nil)
    return @current_user if defined?(@current_user) && @current_user.present?

    # Session-based auth
    if session[:user_id].present?
      @current_user = User.find_by(id: session[:user_id])
      return @current_user if @current_user
    end

    # JWT fallback
    token = request.headers["Authorization"]&.split&.last
    if token.present?
      payload = JsonWebToken.decode(token) rescue nil
      user_id = payload && (payload["user_id"] || payload[:user_id])
      @current_user = User.find_by(id: user_id)
      return @current_user if @current_user
    end

    @current_user = nil
  rescue StandardError
    @current_user = nil
  end

  # Redirect users away from login/signup if already logged in
  def redirect_if_authenticated
    if current_user.present?
      redirect_to dashboard_profile_path, notice: "You are already signed in."
    end
  end

  # Require authentication for protected routes
  def authorize_request
    unless current_user
      respond_to do |format|
        format.html { redirect_to new_session_path, alert: "Please login to access this page." }
        format.json { render json: { error: "Authentication required" }, status: :unauthorized }
      end
    end
  end

  # Prevent browser caching for authenticated pages
  def set_cache_headers
    if current_user.present?
      response.headers["Cache-Control"] = "no-cache, no-store, max-age=0, must-revalidate"
      response.headers["Pragma"] = "no-cache"
      response.headers["Expires"] = "0"
    end
  end
  def prevent_caching
  response.headers["Cache-Control"] = "no-cache, no-store, max-age=0, must-revalidate"
  response.headers["Pragma"] = "no-cache"
  response.headers["Expires"] = "0"
  response.headers["Last-Modified"] = Time.current.httpdate
end

end