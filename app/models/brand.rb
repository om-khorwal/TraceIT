class Brand < ApplicationRecord
  has_many :users, dependent: :nullify
  has_many :products  # product model will be added in next milestones
  validates :name, presence: true
end
