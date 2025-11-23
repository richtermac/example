class Screenshot < ApplicationRecord
  belongs_to :project

  has_one_attached :image

  validates :page_name, presence: true
  validates :image, presence: true
end
