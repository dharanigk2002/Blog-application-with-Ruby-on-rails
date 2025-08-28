class Article < ApplicationRecord
  belongs_to :user
  validates :title, presence: { message: "can't be empty" }, length: { minimum: 3, maximum: 100 }
  validates :description, presence: { message: "can't be empty" }
end