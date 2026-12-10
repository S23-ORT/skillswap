class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { student: 0, admin: 1 }

  has_many :skill_offers, dependent: :destroy
  has_many :help_requests, dependent: :destroy

  validates :name, presence: true
end
