class Rating < ApplicationRecord
  belongs_to :product
  belongs_to :user

  validates :rate_value, presence: { message: "A score is required for the rating!" }, numericality: {greater_than_or_equal_to: 1, less_than_or_equal_to: 5, only_integer: true, message: "The rating must be a whole number from 1 to 5!"}

  validates :commentary, presence: { message: "The rating needs a comment!" }

  validates :user_id, uniqueness: { scope: :product_id, message: "You have already rated this product" }
end
