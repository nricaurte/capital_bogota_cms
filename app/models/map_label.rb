class MapLabel < ApplicationRecord
  belongs_to :site

  validates :text, presence: true

  before_validation :ensure_position

  private

  def ensure_position
    self.position ||= (site&.map_labels&.maximum(:position) || 0) + 1
  end
end
