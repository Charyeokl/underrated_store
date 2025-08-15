class Product < ApplicationRecord
  has_many :categorizations, dependent: :destroy
  has_many :categories, through: :categorizations
  has_many_attached :images

  validates :name, :current_price, :sku, presence: true
end
