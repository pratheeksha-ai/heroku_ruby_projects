class Candidate < ApplicationRecord
  belongs_to :poll
  has_many :votes, dependent: :destroy
  validates :name, presence: true, uniqueness: { scope: :poll_id }
end
