class Admin::UsersController < ApplicationController
  before_action :authorize_admin!

  def index
    @users = User.all.order(approved: :asc, created_at: :desc)
  end

  def update
    @user = User.find(params[:id])
    
    if @user == current_user
      return redirect_to admin_users_path, alert: "You cannot change your own role or status."
    end

    if @user.update(user_params)
      redirect_to admin_users_path, notice: "User status updated successfully."
    else
      redirect_to admin_users_path, alert: "Failed to update user status."
    end
  end

  private

  def user_params
    params.require(:user).permit(:approved)
  end
end
