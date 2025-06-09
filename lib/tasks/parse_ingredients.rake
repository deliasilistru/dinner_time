require "stemmify"

namespace :ingredients do
  desc "Generate list of simplified ingredients from recipes"
  task extract: :environment do
    require "json"
    require "set"

    path = Rails.root.join("db/seeds/recipes-en.json")
    recipes = JSON.parse(File.read(path))
    unique_ingredients = Set.new

    recipes.each do |recipe|
      recipe["ingredients"].each do |raw|
        simplified = raw.downcase
                        .gsub(/^[0-9\/.\s]+/, "")
                        .gsub(/\b\d+(-|\s)?(inch|in|cm|mm|centimeter|millimeter|pound|lb)s?\b/, "") # Remove size/measurement
                        .gsub(/\b(cups?|tablespoons?|teaspoons?|tbsps?|tsps?|oz|ounces?|grams?|g|ml|liters?|lbs?)\b/, "") # Remove units
                        .gsub(/\b(each|sliced|diced|minced|chopped|peeled|cubed|ground|halved|shredded|crushed|seeded|tops cut off|cut into|rings|strips|thinly|stems removed|into thin strips|any color|into chunks|beaten)\b/, "") # Remove cut/prep
                        .gsub(/[^a-z\s-]/i, "")
                        .gsub(/\s+/, " ")
                        .strip
                        .split
                        .join(" ")
        unique_ingredients.add(simplified)
      end
    end

    File.write(Rails.root.join("public/parsed_ingredients.json"), JSON.pretty_generate({ ingredients: unique_ingredients.to_a.sort }))
    puts "✅ Extracted #{unique_ingredients.size} ingredients to public/parsed_ingredients.json"
  end
end
