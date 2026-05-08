class VotesController < ApplicationController
  def create
    @poll = Poll.find(params[:poll_id])
    @candidate = @poll.candidates.find(params[:vote][:candidate_id])
    @vote = @poll.votes.build(candidate: @candidate, user: current_user)

    if @vote.save
      redirect_to polls_path, notice: "Thank you! Your vote for #{@candidate.name} has been recorded successfully."
    else
      redirect_to @poll, alert: @vote.errors.full_messages.to_sentence
    end
  end
end
