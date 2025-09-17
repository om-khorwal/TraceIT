# app/controllers/dashboard/profiles_controller.rb
module Dashboard
  class ProfilesController < ApplicationController
    before_action :authorize_request
    before_action :prevent_caching

    def show
      @user = current_user
    end

    def update
      if current_user.update(user_params)
        redirect_to dashboard_profile_path, notice: "Profile updated successfully."
      else
        render :show, status: :unprocessable_entity
      end
    end

    def change_password
      if current_user.update(password_params)
        redirect_to dashboard_profile_path, notice: "Password changed successfully."
      else
        render :show, status: :unprocessable_entity
      end
    end

    private

    def user_params
      params.require(:user).permit(:name, :email, :phone)
    end

    def password_params
      params.require(:user).permit(:password, :password_confirmation)
    end

    def prevent_caching
      response.headers["Cache-Control"] = "no-cache, no-store, max-age=0, must-revalidate"
      response.headers["Pragma"] = "no-cache" 
      response.headers["Expires"] = "0"
      response.headers["Last-Modified"] = Time.current.httpdate
    end
  end
end 