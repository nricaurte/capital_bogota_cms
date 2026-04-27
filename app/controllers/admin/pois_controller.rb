class Admin::PoisController < Admin::BaseController
  before_action :set_poi, only: %i[show edit update destroy]

  def index
    @pois = Poi.includes(:category, :poi_images).ordered
    @pois = @pois.where(category_id: params[:category_id]) if params[:category_id].present?
    @pois = @pois.where("name LIKE ?", "%#{params[:q]}%") if params[:q].present?
    @categories = Category.ordered
  end

  def show
    @poi.poi_images.build if @poi.poi_images.empty?
  end

  def new
    @poi = Poi.new(published: true)
    3.times { @poi.poi_images.build }
  end

  def create
    @poi = Poi.new(poi_params)
    if @poi.save
      redirect_to admin_poi_path(@poi), notice: "Punto de interés creado."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @poi.poi_images.build if @poi.poi_images.empty?
  end

  def update
    if @poi.update(poi_params)
      redirect_to admin_poi_path(@poi), notice: "Punto actualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @poi.destroy
    redirect_to admin_pois_path, notice: "Punto eliminado."
  end

  private

  def set_poi
    @poi = Poi.find(params[:id])
  end

  def poi_params
    params.require(:poi).permit(
      :slug, :name, :category_id, :neighborhood, :address, :hours,
      :blurb, :fact, :how_to_arrive, :x, :y, :position, :published,
      poi_images_attributes: [ :id, :url, :position, :_destroy ]
    )
  end
end
