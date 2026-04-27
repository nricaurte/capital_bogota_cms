class Poi < ApplicationRecord
  belongs_to :category
  has_many :poi_images, -> { order(:position, :id) }, dependent: :destroy, inverse_of: :poi

  accepts_nested_attributes_for :poi_images, allow_destroy: true, reject_if: ->(a) { a[:url].blank? }

  validates :slug, :name, presence: true
  validates :slug, uniqueness: { case_sensitive: false }
  validates :x, :y, numericality: { only_integer: true }, allow_nil: true

  before_validation :ensure_position
  before_validation :normalize_slug

  scope :ordered, -> { order(:position, :id) }
  scope :published, -> { where(published: true) }
  scope :in_category, ->(slug) {
    if slug.blank? || slug == "all"
      all
    else
      joins(:category).where(categories: { slug: slug })
    end
  }

  def primary_image_url
    poi_images.first&.url
  end

  private

  def ensure_position
    self.position ||= (Poi.maximum(:position) || 0) + 1
    self.published = true if published.nil?
  end

  def normalize_slug
    self.slug = slug.to_s.strip.downcase.parameterize if slug.present?
  end
end
