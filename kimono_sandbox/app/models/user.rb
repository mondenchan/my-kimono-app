class User < ApplicationRecord
  has_secure_password

  has_many :kimono_logs, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :liked_logs, through: :likes, source: :kimono_log

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
