class LeaderboardController < ApplicationController
  def index
    @players = Player.all.sort_by { |p| -p.wins }
  end
end