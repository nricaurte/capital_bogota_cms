class Site < ApplicationRecord
  serialize :nav_links, coder: JSON, type: Array
  serialize :accent_palette, coder: JSON, type: Array

  has_many :metrics, -> { order(:position) }, dependent: :destroy
  has_many :footer_columns, -> { order(:position) }, dependent: :destroy
  has_many :map_labels, -> { order(:position) }, dependent: :destroy

  accepts_nested_attributes_for :metrics, allow_destroy: true, reject_if: :all_blank
  accepts_nested_attributes_for :footer_columns, allow_destroy: true, reject_if: :all_blank
  accepts_nested_attributes_for :map_labels, allow_destroy: true, reject_if: :all_blank

  validates :name, :brand_name, :brand_accent, presence: true

  def self.current
    first || create!(default_attributes)
  end

  def accent_color
    palette = accent_palette.presence || self.class.default_palette
    entry = palette.find { |a| a["key"] == brand_accent }
    entry ? entry["value"] : "#c44a2c"
  end

  def self.default_palette
    [
      { "key" => "terracota", "label" => "Terracota", "value" => "#c44a2c" },
      { "key" => "esmeralda", "label" => "Esmeralda", "value" => "#2d6a4f" },
      { "key" => "indigo",    "label" => "Indigo",    "value" => "#3d5a80" },
      { "key" => "oro",       "label" => "Oro viejo", "value" => "#b5892e" }
    ]
  end

  def self.default_attributes
    {
      name: "Capital Bogotá",
      locale: "es",
      brand_name: "Capital·Bogotá",
      brand_accent: "terracota",
      nav_links: [ "El mapa", "Los 20", "Itinerario", "Español / EN" ],
      edition_label: "— Edición 2026 · Vol. I",
      hero_eyebrow: "— Edición 2026 · Vol. I",
      hero_title_line1: "Una ciudad",
      hero_title_emphasis: "a 2.640",
      hero_title_line3: "metros del cielo.",
      hero_subtitle: "Veinte paradas esenciales para descifrar Bogotá — desde la plaza fundacional hasta los cerros que la vigilan, pasando por mercados, museos y madrugadas.",
      map_theme: "papel",
      map_section_eyebrow: "— Cap. 01",
      map_section_title_pre: "El",
      map_section_title_emphasis: "mapa",
      map_section_description: "Haz clic en cualquier pin para ver su ficha completa con imágenes, dirección e instrucciones de cómo llegar.",
      grid_section_eyebrow: "— Cap. 02",
      grid_section_title_pre: "Los",
      grid_section_title_emphasis: "veinte",
      grid_section_description: "Una selección editorial: ningún lugar está aquí por llenar la lista. Cada uno aporta algo irrepetible a la gramática de la capital.",
      route_section_eyebrow: "— Cap. 03",
      route_section_title_pre: "Arma tu",
      route_section_title_emphasis: "itinerario",
      route_section_description: "Selecciona puntos del mapa o del listado para armar una ruta. Ajusta según tus días en la ciudad.",
      route_empty_message: "Haz clic en los pines para añadirlos a tu ruta.",
      footer_tagline: "Guía de viaje editorial curada para quienes quieren descifrar la capital colombiana más allá de los clichés.",
      footer_copyright: "© 2026 Capital·Bogotá. Impreso digitalmente en la sabana.",
      footer_edition: "Edición 2026 · Vol. I",
      accent_palette: default_palette
    }
  end
end
