class Camera < ApplicationRecord
  has_many :bookings
  belongs_to :user
  has_one_attached :photo

 # validates :photo, presence: true


end
