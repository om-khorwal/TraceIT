module Dashboard
  class ProfilesController < ApplicationController
    before_action :require_login

    def show
      @user = current_user
      @brand = @user.brand
    end

    def update
      if current_user.update(user_params)
        redirect_to dashboard_profile_path, notice: "Profile updated"
      else
        render :show, status: :unprocessable_entity
      end
    end

    def change_password
      if current_user.update(password_params)
        redirect_to dashboard_profile_path, notice: "Password changed"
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
  end
end
