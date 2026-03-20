class Player < ApplicationRecord
  has_many :won_matches, class_name: 'Match', foreign_key: 'winner_id', dependent: :destroy
  has_many :lost_matches, class_name: 'Match', foreign_key: 'loser_id', dependent: :destroy

  validates :name, presence: true, uniqueness: true

  def wins
    won_matches.count
  end

  def losses
    lost_matches.count
  end
end