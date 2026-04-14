class Service < ApplicationRecord
  CATEGORIES = %w[haircut coloring styling treatment nails massage facial waxing makeup other].freeze

  belongs_to :salon

  validates :name,             presence: true, length: { maximum: 100 }
  validates :category,         inclusion: { in: CATEGORIES }
  validates :duration_minutes, presence: true, numericality: { greater_than: 0 }
  validates :price,            presence: true, numericality: { greater_than_or_equal_to: 0 }

  scope :active, -> { where(active: true) }
  scope :by_category, ->(cat) { where(category: cat) }
end
