class Admin::SitesController < Admin::BaseController
  def edit
  end

  def update
    if @site.update(site_params)
      redirect_to edit_admin_site_path, notice: "Configuración del sitio actualizada."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def update_tweak
    key = params[:key]
    value = params[:value]
    allowed = %w[brand_accent map_theme]
    if allowed.include?(key)
      @site.update(key => value)
    end
    redirect_back(fallback_location: root_path)
  end

  private

  def site_params
    params.require(:site).permit(
      :name, :locale, :brand_name, :brand_accent, :edition_label,
      :hero_eyebrow, :hero_title_line1, :hero_title_emphasis, :hero_title_line3, :hero_subtitle,
      :map_theme,
      :map_section_eyebrow, :map_section_title_pre, :map_section_title_emphasis, :map_section_description,
      :grid_section_eyebrow, :grid_section_title_pre, :grid_section_title_emphasis, :grid_section_description,
      :route_section_eyebrow, :route_section_title_pre, :route_section_title_emphasis, :route_section_description,
      :route_empty_message,
      :footer_tagline, :footer_copyright, :footer_edition,
      nav_links: []
    ).tap do |sp|
      if params[:site][:nav_links_text]
        sp[:nav_links] = params[:site][:nav_links_text].to_s.split("\n").map(&:strip).reject(&:blank?)
      end
    end
  end
end
