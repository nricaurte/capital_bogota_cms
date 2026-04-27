class Admin::MapLabelsController < Admin::BaseController
  before_action :set_label, only: %i[edit update destroy]

  def index
    @labels = @site.map_labels
  end

  def new
    @label = @site.map_labels.build(font_size: 11, letter_spacing: 1.5, rotation: 0)
  end

  def create
    @label = @site.map_labels.build(label_params)
    if @label.save
      redirect_to admin_map_labels_path, notice: "Etiqueta creada."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @label.update(label_params)
      redirect_to admin_map_labels_path, notice: "Etiqueta actualizada."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @label.destroy
    redirect_to admin_map_labels_path, notice: "Etiqueta eliminada."
  end

  private

  def set_label
    @label = @site.map_labels.find(params[:id])
  end

  def label_params
    params.require(:map_label).permit(:text, :x, :y, :font_size, :letter_spacing, :rotation, :position)
  end
end
