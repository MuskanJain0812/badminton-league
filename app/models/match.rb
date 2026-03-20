class Match < ApplicationRecord
  belongs_to :winner, class_name: 'Player', foreign_key: 'winner_id'
  belongs_to :loser,  class_name: 'Player', foreign_key: 'loser_id'

  validate :players_must_be_different
  validates :winner, presence: true
  validates :loser, presence: true

  private

  def players_must_be_different
    errors.add(:base, "Winner and loser cannot be same") if winner_id == loser_id
  end
end