class Admin::FooterColumnsController < Admin::BaseController
  before_action :set_column, only: %i[edit update destroy]

  def index
    @columns = @site.footer_columns
  end

  def new
    @column = @site.footer_columns.build
  end

  def create
    @column = @site.footer_columns.build(column_params)
    if @column.save
      redirect_to admin_footer_columns_path, notice: "Columna creada."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @column.update(column_params)
      redirect_to admin_footer_columns_path, notice: "Columna actualizada."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @column.destroy
    redirect_to admin_footer_columns_path, notice: "Columna eliminada."
  end

  private

  def set_column
    @column = @site.footer_columns.find(params[:id])
  end

  def column_params
    params.require(:footer_column).permit(:title, :position, :items_text)
  end
end
