class Organisation < ApplicationRecord
  has_many :events, dependent: :destroy
  has_one :department
  def abbr_with_name
    "(#{abbreviation}) #{name}"
  end
end
