class Poll < ApplicationRecord
  enum :status, { active: 0, closed: 1 }
  has_many :candidates, dependent: :destroy
  has_many :votes, dependent: :destroy
  has_many :users, through: :votes

  validates :title, presence: true, uniqueness: true
  validates :description, presence: true
end
