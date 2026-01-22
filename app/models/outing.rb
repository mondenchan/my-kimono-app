class Outing < ApplicationRecord
  belongs_to :user
  has_many_attached :photos

  validates :mobility, numericality: {
    only_integer: true,
    in: 1..5,
    message: "は1〜5の範囲で入力してください"
  }, allow_nil: true

  validates :dressing_time, numericality: {
    only_integer: true,
    greater_than: 0,
    message: "は1以上の数値で入力してください"
  }, allow_nil: true
end
