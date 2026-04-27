class CreateSites < ActiveRecord::Migration[8.1]
  def change
    create_table :sites do |t|
      t.string :name
      t.string :locale
      t.string :brand_name
      t.string :brand_accent
      t.text :nav_links
      t.string :edition_label
      t.string :hero_eyebrow
      t.string :hero_title_line1
      t.string :hero_title_emphasis
      t.string :hero_title_line3
      t.text :hero_subtitle
      t.string :map_theme
      t.string :map_section_eyebrow
      t.string :map_section_title_pre
      t.string :map_section_title_emphasis
      t.text :map_section_description
      t.string :grid_section_eyebrow
      t.string :grid_section_title_pre
      t.string :grid_section_title_emphasis
      t.text :grid_section_description
      t.string :route_section_eyebrow
      t.string :route_section_title_pre
      t.string :route_section_title_emphasis
      t.text :route_section_description
      t.text :route_empty_message
      t.text :footer_tagline
      t.string :footer_copyright
      t.string :footer_edition
      t.text :accent_palette

      t.timestamps
    end
  end
end
