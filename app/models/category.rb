class Category < ApplicationRecord
  has_many :pois, dependent: :restrict_with_error

  validates :slug, :label, presence: true, uniqueness: { case_sensitive: false }
  validates :color, format: { with: /\A#?([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})\z/, allow_blank: true }

  before_validation :ensure_position
  before_validation :normalize_slug

  scope :ordered, -> { order(:position, :id) }

  def self.fallback_palette
    {
      "monumento"   => { bg: "#c44a2c", fg: "#fafaf7" },
      "museo"       => { bg: "#3a342a", fg: "#e8ddb8" },
      "barrio"      => { bg: "#b5892e", fg: "#141414" },
      "parque"      => { bg: "#2d4a3e", fg: "#e8ddb8" },
      "gastronomia" => { bg: "#8a3d2d", fg: "#fafaf7" },
      "nocturna"    => { bg: "#253240", fg: "#e8ddb8" }
    }
  end

  def fallback_bg
    self.class.fallback_palette.dig(slug, :bg) || color.presence || "#c44a2c"
  end

  def fallback_fg
    self.class.fallback_palette.dig(slug, :fg) || "#fafaf7"
  end

  private

  def ensure_position
    self.position ||= (Category.maximum(:position) || 0) + 1
  end

  def normalize_slug
    self.slug = slug.to_s.strip.downcase.parameterize if slug.present?
  end
end
