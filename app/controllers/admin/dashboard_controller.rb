class Admin::DashboardController < ApplicationController
  before_action :authorize_admin!

  def index
    @polls = Poll.all
    @users_count = User.count
    @pending_users_count = User.where(approved: false).count
    @votes_count = Vote.count
  end
end
