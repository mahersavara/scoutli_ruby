class Discovery < ApplicationRecord
  belongs_to :user
  acts_as_taggable_on :tags
  has_many :comments, dependent: :destroy
  has_many :ratings, dependent: :destroy

  geocoded_by :full_address
  after_validation :geocode, if: :address_components_changed?

  def full_address
    [street_address, district, city, country].compact.join(', ')
  end

  private

  def address_components_changed?
    street_address_changed? || district_changed? || city_changed? || country_changed?
  end
end
