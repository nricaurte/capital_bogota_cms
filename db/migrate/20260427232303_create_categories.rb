class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.string :slug
      t.string :label
      t.string :color
      t.integer :position

      t.timestamps
    end
    add_index :categories, :slug, unique: true
  end
end
