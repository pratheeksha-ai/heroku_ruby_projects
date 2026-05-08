class Admin::CandidatesController < ApplicationController
  before_action :authorize_admin!
  before_action :set_poll, only: [:new, :create]
  before_action :set_candidate, only: [:edit, :update, :destroy]

  def new
    @candidate = @poll.candidates.build
  end

  def create
    @candidate = @poll.candidates.build(candidate_params)
    if @candidate.save
      redirect_to admin_poll_path(@poll), notice: "Candidate added successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @candidate.update(candidate_params)
      redirect_to admin_poll_path(@candidate.poll), notice: "Candidate updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    poll = @candidate.poll
    @candidate.destroy
    redirect_to admin_poll_path(poll), notice: "Candidate removed successfully."
  end

  private

  def set_poll
    @poll = Poll.find(params[:poll_id])
  end

  def set_candidate
    @candidate = Candidate.find(params[:id])
  end

  def candidate_params
    params.require(:candidate).permit(:name)
  end
end
