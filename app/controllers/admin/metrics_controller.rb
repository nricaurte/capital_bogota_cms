class Admin::MetricsController < Admin::BaseController
  before_action :set_metric, only: %i[edit update destroy]

  def index
    @metrics = @site.metrics
  end

  def new
    @metric = @site.metrics.build
  end

  def create
    @metric = @site.metrics.build(metric_params)
    if @metric.save
      redirect_to admin_metrics_path, notice: "Métrica creada."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @metric.update(metric_params)
      redirect_to admin_metrics_path, notice: "Métrica actualizada."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @metric.destroy
    redirect_to admin_metrics_path, notice: "Métrica eliminada."
  end

  private

  def set_metric
    @metric = @site.metrics.find(params[:id])
  end

  def metric_params
    params.require(:metric).permit(:label, :value, :position)
  end
end
