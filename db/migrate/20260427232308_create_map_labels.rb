class CreateMapLabels < ActiveRecord::Migration[8.1]
  def change
    create_table :map_labels do |t|
      t.references :site, null: false, foreign_key: true
      t.string :text
      t.integer :x
      t.integer :y
      t.integer :font_size
      t.decimal :letter_spacing
      t.integer :rotation
      t.integer :position

      t.timestamps
    end
  end
end
