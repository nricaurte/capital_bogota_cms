class Admin::DashboardController < Admin::BaseController
  def index
    @poi_count = Poi.count
    @published_count = Poi.published.count
    @category_count = Category.count
    @image_count = PoiImage.count
    @recent_pois = Poi.order(updated_at: :desc).limit(6).includes(:category)
    @categories = Category.left_joins(:pois).group(:id).order(:position).select("categories.*, COUNT(pois.id) AS pois_count")
  end
end
