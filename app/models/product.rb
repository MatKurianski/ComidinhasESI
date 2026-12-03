class Product < ApplicationRecord
  validates :name, presence: { message: "Product name is required" }
  validates :price, presence: { message: "Product price is required" },
   format: { with: /\A\d+(?:\.\d{0,2})?\z/, message: "Price format is invalid" }, numericality: { greater_than: 0.49, less_than: 10000, message: "Price must be a number between R$ 0.50 and R$ 10,000"}
  validates :categories, :length => { :minimum => 1 , message: "Select at least one category"}
  has_and_belongs_to_many :categories

  has_one_attached :photo

  belongs_to :user
  
  validates :photo, presence: { message: "A product photo is required"}

  has_many :ratings, dependent: :destroy
end
