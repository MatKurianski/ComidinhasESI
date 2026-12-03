class User < ApplicationRecord
  has_secure_password
  
  validates :email, presence: { message: "Email is required" },
            format: {with: URI::MailTo::EMAIL_REGEXP, message: "The email address is invalid"},
            uniqueness: { message: "That email is already in use"}

  validates :username, presence: { message: "Username is required" }, 
          uniqueness: { message: "That username is already taken"}

  validates :password, presence: { message: "Password is required" },
            confirmation: { message: "Password confirmation does not match" }, :on => :create

  has_one_attached :avatar

  has_many :products, dependent: :destroy
  has_many :suggestion_votes, dependent: :destroy
  has_many :ratings, dependent: :destroy
end
