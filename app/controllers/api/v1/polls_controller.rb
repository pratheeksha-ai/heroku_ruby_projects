module Api
  module V1
    class PollsController < ActionController::API
      def index
        @polls = Poll.all
        render json: @polls, include: :candidates
      end

      def show
        @poll = Poll.find(params[:id])
        render json: @poll, include: :candidates
      end

      def results
        @poll = Poll.find(params[:id])
        if @poll.active?
          return render json: { error: "Results are hidden until the poll is closed." }, status: :forbidden
        end

        results = @poll.candidates.map do |candidate|
          {
            candidate_id: candidate.id,
            name: candidate.name,
            votes_count: candidate.votes.count,
            percentage: @poll.votes.count > 0 ? (candidate.votes.count.to_f / @poll.votes.count * 100).round(2) : 0
          }
        end
        render json: {
          poll: @poll.title,
          total_votes: @poll.votes.count,
          results: results
        }
      end
    end
  end
end
