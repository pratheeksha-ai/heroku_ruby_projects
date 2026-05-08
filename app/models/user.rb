class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { user: 0, admin: 1 }
  has_many :votes, dependent: :destroy
  has_many :polls, through: :votes

  validate :prevent_self_demotion, on: :update

  def active_for_authentication?
    super && approved?
  end

  def inactive_message
    approved? ? super : :not_approved
  end

  private

  def prevent_self_demotion
    if email == 'admin@example.com' && (role_changed? || approved_changed?)
      errors.add(:base, "The primary administrator account cannot have its role or status changed.")
      throw(:abort) if role_changed? || approved_changed?
    end
  end
end
