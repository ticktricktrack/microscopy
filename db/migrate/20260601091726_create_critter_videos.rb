class CreateCritterVideos < ActiveRecord::Migration[8.1]
  def change
    create_table :critter_videos do |t|
      t.references :critter, null: false, foreign_key: true
      t.references :video, null: false, foreign_key: true

      t.timestamps
    end
  end
end
