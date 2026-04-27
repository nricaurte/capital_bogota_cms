class Admin::PoiImagesController < Admin::BaseController
  before_action :set_poi
  before_action :set_image, only: %i[edit update destroy]

  def new
    @image = @poi.poi_images.build
  end

  def create
    @image = @poi.poi_images.build(image_params)
    if @image.save
      redirect_to admin_poi_path(@poi), notice: "Imagen añadida."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @image.update(image_params)
      redirect_to admin_poi_path(@poi), notice: "Imagen actualizada."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @image.destroy
    redirect_to admin_poi_path(@poi), notice: "Imagen eliminada."
  end

  private

  def set_poi
    @poi = Poi.find(params[:poi_id])
  end

  def set_image
    @image = @poi.poi_images.find(params[:id])
  end

  def image_params
    params.require(:poi_image).permit(:url, :position)
  end
end
