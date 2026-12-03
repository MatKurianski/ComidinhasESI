class Suggestion < ApplicationRecord
  validates :name, presence: { message: "Suggestion cannot be blank" }
  has_many :suggestion_votes, dependent: :destroy 
end
