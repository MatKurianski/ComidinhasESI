class SuggestionVote < ApplicationRecord
  belongs_to :user, required: true
  belongs_to :suggestion, counter_cache: true, required: true

  validates :user_id, uniqueness: { scope: :suggestion_id, message: "Você já votou nesta sugestão" }
end
