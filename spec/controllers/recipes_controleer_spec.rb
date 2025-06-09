require "rails_helper"

RSpec.describe "Recipes", type: :request do
  describe "GET /search" do
    before do
      Recipe.create!(
        title: "Banana Bread",
        cook_time: 45,
        prep_time: 10,
        ratings: 4.5,
        ingredients: [ "3 ripe bananas", "2 eggs", "1 cup flour" ]
      )

      Recipe.create!(
        title: "Omelette",
        cook_time: 5,
        prep_time: 5,
        ratings: 4.0,
        ingredients: [ "2 eggs", "1 tbsp milk" ]
      )
    end

    it "shows recipes matching a keyword" do
      get "/recipes/search", params: { ingredients: "banana" }
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Banana Bread")
      expect(response.body).not_to include("Omelette")
    end
  end
end
