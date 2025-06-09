require 'rails_helper'

RSpec.describe Recipe, type: :model do
  subject do
    described_class.new(
      title: 'Test Recipe',
      cook_time: 30,
      prep_time: 15,
      ratings: 4.2,
      ingredients: [ 'flour', 'egg' ]
    )
  end

  it 'is valid with all required attributes' do
    expect(subject).to be_valid
  end

  it 'is invalid without a title' do
    subject.title = nil
    expect(subject).not_to be_valid
  end

  it 'is invalid without a cook_time' do
    subject.cook_time = nil
    expect(subject).not_to be_valid
  end

  it 'is invalid without a prep_time' do
    subject.prep_time = nil
    expect(subject).not_to be_valid
  end

  it 'is invalid without a rating' do
    subject.ratings = nil
    expect(subject).not_to be_valid
  end

  it 'is invalid with empty ingredients' do
    subject.ingredients = []
    expect(subject).not_to be_valid
  end
end
