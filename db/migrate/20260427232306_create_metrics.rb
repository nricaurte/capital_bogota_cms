class CreateMetrics < ActiveRecord::Migration[8.1]
  def change
    create_table :metrics do |t|
      t.references :site, null: false, foreign_key: true
      t.string :label
      t.string :value
      t.integer :position

      t.timestamps
    end
  end
end
