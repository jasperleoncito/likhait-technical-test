require 'rails_helper'

RSpec.describe Category, type: :model do
  describe "validations" do
    it "is valid with a name" do
      expect(Category.new(name: "Subscriptions")).to be_valid
    end

    it "is invalid without a name" do
      category = Category.new(name: "")
      expect(category).not_to be_valid
      expect(category.errors[:name]).to be_present
    end

    it "is invalid when the name is already taken (case-insensitive)" do
      Category.create!(name: "Food")
      duplicate = Category.new(name: "food")
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:name]).to be_present
    end

    it "strips surrounding whitespace from the name" do
      category = Category.create!(name: "  Groceries  ")
      expect(category.name).to eq("Groceries")
    end
  end
end
