class Camera < ApplicationRecord
  has_many :bookings
  has_many :photos

  def index
    @cameras = Camera.all
  end


  def show
     @camera = Camera.find(params[:id])
  end

  def camara_params
    params.require(:camara).permit(:brand, :model, photos: [])
  end




end
