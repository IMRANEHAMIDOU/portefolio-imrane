class Skill < ApplicationRecord
  # Relations
  belongs_to :category

  # Validations
  validates :name, presence: true
  validates :percent, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }
end