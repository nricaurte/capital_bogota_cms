class CreatePois < ActiveRecord::Migration[8.1]
  def change
    create_table :pois do |t|
      t.string :slug
      t.string :name
      t.references :category, null: false, foreign_key: true
      t.string :neighborhood
      t.string :address
      t.string :hours
      t.text :blurb
      t.text :fact
      t.text :how_to_arrive
      t.integer :x
      t.integer :y
      t.integer :position
      t.boolean :published

      t.timestamps
    end
    add_index :pois, :slug, unique: true
  end
end
