class LandingController < ApplicationController
  def show
    @site = Site.current
    @categories = Category.ordered
    @pois = Poi.published.includes(:category, :poi_images).ordered

    if params[:slugs].present?
      slugs = params[:slugs].split(",")
      by_slug = Poi.published.where(slug: slugs).index_by(&:slug)
      @preloaded_route = slugs.map { |s| by_slug[s] }.compact
    end
  end

  def poi
    @poi = Poi.published.includes(:category, :poi_images).find_by!(slug: params[:slug])
    @site = Site.current
    render "landing/poi", layout: false, formats: [ :html ]
  end
end
