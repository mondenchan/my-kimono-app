class CreateKimonoLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :kimono_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.text :content
      t.string :kimono_type
      t.integer :mobility
      t.text :reactions

      t.timestamps
    end
  end
end
