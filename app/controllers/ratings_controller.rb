class RatingsController < ApplicationController
  load_and_authorize_resource
  before_action :authenticate_user!
  before_action :set_discovery

  # POST /discoveries/:discovery_id/ratings
  def create
    @rating = @discovery.ratings.find_or_initialize_by(user: current_user)
    @rating.update(rating_params)

    redirect_to @discovery
  end

  private

  def set_discovery
    @discovery = Discovery.find(params[:discovery_id])
  end

  def rating_params
    params.require(:rating).permit(:value)
  end
end
