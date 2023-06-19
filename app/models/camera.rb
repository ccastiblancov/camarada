class Camera < ApplicationRecord
  has_many :bookings

  def index
    @cameras = Camera.all
  end


  def show
     @camera = Camera.find(params[:id])
  end



  private

  def camara_params
    params.require(:camara).permit(:brand, :model, :photo)
  end




end
