class StaffMember < ApplicationRecord
  belongs_to :salon

  validates :user_id,        presence: true
  validates :specialization, presence: true, length: { maximum: 100 }
  validates :experience_years,
            numericality: { greater_than_or_equal_to: 0 },
            allow_nil: true

  scope :active, -> { where(active: true) }
end
