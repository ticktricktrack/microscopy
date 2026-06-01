class CreateCritters < ActiveRecord::Migration[8.1]
  def change
    create_table :critters do |t|
      t.string :name
      t.string :latin_name
      t.text :description

      t.timestamps
    end
  end
end
