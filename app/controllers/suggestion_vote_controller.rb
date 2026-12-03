class SuggestionVoteController < ApplicationController
  before_action :authorized, only: [:create, :destroy]
  before_action :find_suggestion, only: [:create, :destroy]

  def create
    suggestion_vote = @suggestion.suggestion_votes.build(user: current_user)
    if suggestion_vote.save
      render json: { message: "created" }
    else
      head :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotUnique
    head :unprocessable_entity
  end

  def destroy
    vote = @suggestion.suggestion_votes.find_by(user_id: current_user.id)
    vote.destroy if vote
    render json: { message: "destroyed" }
  end

  private
  def suggestion_params
    params.require(:suggestion_vote).permit(:suggestion_id)
  end

  def find_suggestion
    @suggestion = Suggestion.find(params[:suggestion_id])
  end
end
