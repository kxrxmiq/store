class Product < ApplicationRecord
    include Product::Notifications
    has_one_attached :featured_image
    validates :name, presence: true
    has_rich_text :description
    validates :inventory_count, numericality: { greater_than_or_equal_to: 0 }
end
