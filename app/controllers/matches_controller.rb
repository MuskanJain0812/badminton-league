class MatchesController < ApplicationController
  skip_before_action :verify_authenticity_token

  def index
    @matches = Match.includes(:winner, :loser).order(created_at: :desc)
  end

  def new
    @match = Match.new
    @players = Player.all
  end

  def create
    match = Match.new(match_params)
    if match.save
      redirect_to leaderboard_path
    else
      @players = Player.all
      render :new
    end
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end