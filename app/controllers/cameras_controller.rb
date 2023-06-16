class CamerasController < ApplicationController

  def index
    
  end

  def show
    @camera = Camera.find(params[:id])
  end

end
