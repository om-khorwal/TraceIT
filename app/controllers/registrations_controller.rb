class RegistrationsController < ApplicationController
  def new
    @brand = Brand.new
    @user = User.new
  end

  def create
    ActiveRecord::Base.transaction do
      @brand = Brand.create!(brand_params)
      @user = @brand.users.create!(user_params.merge(role: "brand_owner"))

      # set session so user is logged in after signup
      session[:user_id] = @user.id

      redirect_to dashboard_profile_path, notice: "Welcome to TraceIT!"
    end
  rescue ActiveRecord::RecordInvalid => e
    flash.now[:alert] = e.record.errors.full_messages.join(", ")
    render :new, status: :unprocessable_entity
  end

  private

  def brand_params
    params.require(:brand).permit(:name, :contact_person, :contact_number, :email, :address, :pincode)
  end

  def user_params
    params.require(:user).permit(:name, :email, :phone, :password, :password_confirmation)
  end
end
