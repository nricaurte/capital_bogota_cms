class PoiImage < ApplicationRecord
  belongs_to :poi

  validates :url, presence: true

  before_validation :ensure_position

  private

  def ensure_position
    self.position ||= (poi&.poi_images&.maximum(:position) || 0) + 1
  end
end
