class Like < ApplicationRecord
  belongs_to :user
  belongs_to :kimono_log

  validates :user_id, uniqueness: { scope: :kimono_log_id }
end
