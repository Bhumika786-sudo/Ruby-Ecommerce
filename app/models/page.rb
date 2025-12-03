class Page < ApplicationRecord
  validates :title, presence: true
  validates :permalink, presence: true, uniqueness: true
end
