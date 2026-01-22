class CreateLikes < ActiveRecord::Migration[8.1]
  def change
    create_table :likes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :kimono_log, null: false, foreign_key: true

      t.timestamps
    end

    add_index :likes, [:user_id, :kimono_log_id], unique: true
  end
end
