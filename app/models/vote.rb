class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :poll
  belongs_to :candidate

  validates :user_id, uniqueness: { scope: :poll_id, message: "has already voted in this poll" }
  validate :user_cannot_be_admin

  private

  def user_cannot_be_admin
    errors.add(:user_id, "Admins are not allowed to vote.") if user&.admin?
  end
end
