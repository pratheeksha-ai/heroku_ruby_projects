class PollsController < ApplicationController
  skip_before_action :authenticate_user!, only: [:index]

  def index
    @polls = Poll.all.order(status: :asc, created_at: :desc)
  end

  def show
    @poll = Poll.find(params[:id])
    @vote = current_user.votes.find_by(poll: @poll)
  end
end
