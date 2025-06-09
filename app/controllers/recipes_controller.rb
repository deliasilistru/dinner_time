class RecipesController < ApplicationController
  def search_form
  end

  def normalize(str)
    str.downcase.gsub("-", " ").gsub(/[^a-z0-9\s]/i, "").strip
  end

  def search
    input = params[:ingredients].to_s.downcase.split(",").map { |term| normalize(term) }.uniq

    @recipes = Recipe.all.map do |recipe|
      matched = []
      matched_normalized = []

      recipe.ingredients.each do |ingredient|
        norm_ingredient = normalize(ingredient)

        match_found = input.any? do |term|
          norm_ingredient.include?(term)
        end

        next unless match_found

        matched << ingredient
        matched_normalized << norm_ingredient
      end

      {
        recipe: recipe,
        match_count: matched.size,
        matched: matched,
        matched_normalized: matched_normalized
      }
    end

    @recipes = @recipes
      .select { |r| r[:match_count] > 0 }
      .sort_by { |r| [ -r[:match_count], -r[:recipe].ratings.to_f ] }
  end
end
