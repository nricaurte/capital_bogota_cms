class CreatePoiImages < ActiveRecord::Migration[8.1]
  def change
    create_table :poi_images do |t|
      t.references :poi, null: false, foreign_key: true
      t.string :url
      t.integer :position

      t.timestamps
    end
  end
end
