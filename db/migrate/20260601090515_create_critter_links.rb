class CreateCritterLinks < ActiveRecord::Migration[8.1]
  def change
    create_table :critter_links do |t|
      t.references :critter, null: false, foreign_key: true
      t.string :url
      t.string :label

      t.timestamps
    end
  end
end
