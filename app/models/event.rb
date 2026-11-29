class Event < ApplicationRecord
  has_many :reservations, dependent: :destroy, inverse_of: :event
  belongs_to :employee
  belongs_to :organisation
  has_one :event_type
  has_one_attached :sarf
  # accepts_nested_attributes_for :reservations, allow_destroy: true
  def reservations_attributes=(reservations_attributes)
    reservations_attributes.values.each do |resv_attr|
      reservation = Reservation.find_or_create_by(resv_attr)
      puts "PINGAS"
      self.reservations << reservation
    end
  end

  attr_accessor :reservations_attributes
end

class Reservation < ApplicationRecord
  belongs_to :event
end
