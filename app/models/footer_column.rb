class FooterColumn < ApplicationRecord
  belongs_to :site

  serialize :items, coder: JSON, type: Array

  validates :title, presence: true

  before_validation :ensure_position

  def items_text
    Array(items).join("\n")
  end

  def items_text=(text)
    self.items = text.to_s.split("\n").map(&:strip).reject(&:blank?)
  end

  private

  def ensure_position
    self.position ||= (site&.footer_columns&.maximum(:position) || 0) + 1
  end
end
