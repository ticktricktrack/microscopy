class CritterLink < ApplicationRecord
  belongs_to :critter

  validates :url, presence: true
  validates :label, presence: true
end
