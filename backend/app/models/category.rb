class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy

  validates :name, presence: true,
                   length: { maximum: 100 },
                   uniqueness: { case_sensitive: false }

  # Trim surrounding whitespace before validation so " Food " and "Food" are
  # treated as the same category and cannot both be created.
  before_validation :normalize_name

  private

  def normalize_name
    self.name = name.strip if name.present?
  end
end
