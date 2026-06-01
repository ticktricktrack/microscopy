class CreateVideos < ActiveRecord::Migration[8.1]
  def change
    create_table :videos do |t|
      t.string :title
      t.text :description
      t.string :youtube_link
      t.string :preview_image
      t.string :reddit_link
      t.date :upload_date

      t.timestamps
    end
  end
end
