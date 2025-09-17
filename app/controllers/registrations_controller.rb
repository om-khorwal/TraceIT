# app/controllers/registrations_controller.rb
class RegistrationsController < ApplicationController
  before_action :redirect_if_authenticated, only: %i[new create]
  before_action :prevent_caching, only: %i[new create]


  def new
  end

  def create
    brand = Brand.create!(brand_params)
    user  = brand.users.create!(user_params.merge(role: 'brand_owner'))
    session[:user_id] = user.id
    redirect_to dashboard_profile_path, notice: "Account created."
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






