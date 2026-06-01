class Critter < ApplicationRecord
  has_many :critter_videos, dependent: :destroy
  has_many :videos, through: :critter_videos
  has_many :critter_links, dependent: :destroy
  has_many_attached :photos

  validates :name, presence: true
end
