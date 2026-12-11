class Picture < ApplicationRecord
  has_one_attached :pic
  has_many :comments, as: :commentable
  has_many :likes, as: :likable
  belongs_to :creator, class_name: "User"
end
