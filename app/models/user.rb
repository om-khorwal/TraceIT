# app/models/user.rb
class User < ApplicationRecord
  has_secure_password

  enum :role, { brand_owner: 0, admin: 1 }

  validates :email, presence: true, uniqueness: true
  validates :name, presence: true
end
