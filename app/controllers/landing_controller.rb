class LandingController < ApplicationController
  def show
    @site = Site.current
    @categories = Category.ordered
    @pois = Poi.published.includes(:category, :poi_images).ordered
  end

  def poi
    @poi = Poi.includes(:category, :poi_images).find_by!(slug: params[:slug])
    @site = Site.current
    respond_to do |format|
      format.html { render layout: false }
      format.turbo_stream
    end
  end
end
