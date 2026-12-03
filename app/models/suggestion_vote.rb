class SuggestionVote < ApplicationRecord
  belongs_to :user, required: true
  belongs_to :suggestion, counter_cache: true, required: true

  validates :user_id, uniqueness: { scope: :suggestion_id, message: "You have already voted on this suggestion" }
end
