class Video < ApplicationRecord
  has_many :critter_videos, dependent: :destroy
  has_many :critters, through: :critter_videos

  validates :title, presence: true
  validates :youtube_link, presence: true
  validates :upload_date, presence: true
end
