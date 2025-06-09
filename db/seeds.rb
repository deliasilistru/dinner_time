# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'json'

file_path = Rails.root.join('db/seeds', 'recipes-en.json')
recipes = JSON.parse(File.read(file_path))

recipes.each do |recipe_data|
  Recipe.create!(
    title:       recipe_data['title'],
    cook_time:   recipe_data['cook_time'],
    prep_time:   recipe_data['prep_time'],
    ingredients: recipe_data['ingredients'],
    ratings:     recipe_data['ratings'],
    cuisine:     recipe_data['cuisine'],
    category:    recipe_data['category'],
    author:      recipe_data['author'],
    image:       recipe_data['image']
  )
end

puts "Seeded #{Recipe.count} recipes!"
