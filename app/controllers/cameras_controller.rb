class CamerasController < ApplicationController
  def index
    @cameras = Camera.all
  end

  def new
    @camera = Camera.new
  end

  def create
    @camera = Camera.new(camera_params)
    @camera.save
    redirect_to @camera
  end

  def show
    @camera = Camera.find(params[:id])
  end

  private

  def camera_params
    params.require(:camera).permit(:brand, :model, :photo)
  end



end
