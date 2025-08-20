class Profile < ApplicationRecord
  belongs_to :designation
  belongs_to :department
  belongs_to :user, optional: true

  validates :name, presence: true
  validates :age, presence: true
  validates :gender, presence: true
  validates :employement_type, presence: true
  validates :joined_at, presence: true
  validates :work_experience, presence: true
  validates :phone, presence: true
  validates :address, presence: true

  attr_accessor :email
  attr_accessor :password
  attr_accessor :password_confirmation
end
