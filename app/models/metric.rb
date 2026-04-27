class Metric < ApplicationRecord
  belongs_to :site

  validates :label, :value, presence: true

  before_validation :ensure_position

  private

  def ensure_position
    self.position ||= (site&.metrics&.maximum(:position) || 0) + 1
  end
end
