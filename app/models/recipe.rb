class Recipe < ApplicationRecord
  validates :title, :cook_time, :prep_time, :ratings, presence: true
  validates :ingredients, length: { minimum: 1 }
end
