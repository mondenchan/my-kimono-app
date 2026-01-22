class CreateOutings < ActiveRecord::Migration[8.1]
  def change
    create_table :outings do |t|
      t.date :date
      t.string :place
      t.string :kimono_type
      t.integer :dressing_time
      t.integer :mobility
      t.text :reaction
      t.text :memo

      t.timestamps
    end
  end
end
