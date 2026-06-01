class Video < ApplicationRecord
  validates :title, presence: true
  validates :youtube_link, presence: true
  validates :upload_date, presence: true
end
