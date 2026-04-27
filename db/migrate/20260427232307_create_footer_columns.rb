class CreateFooterColumns < ActiveRecord::Migration[8.1]
  def change
    create_table :footer_columns do |t|
      t.references :site, null: false, foreign_key: true
      t.string :title
      t.text :items
      t.integer :position

      t.timestamps
    end
  end
end
