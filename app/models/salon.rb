class Salon < ApplicationRecord
  has_many :services,      dependent: :destroy
  has_many :staff_members, dependent: :destroy

  validates :name,       presence: true, length: { maximum: 100 }
  validates :address,    presence: true
  validates :city,       presence: true
  validates :owner_id,   presence: true
  validates :email,      format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true

  scope :active, -> { where(active: true) }
  scope :by_city, ->(city) { where('city ILIKE ?', "%#{city}%") }
end
