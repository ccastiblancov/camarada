class CamerasController < ApplicationController
  before_action :set_camera, only: %i[show edit update destroy]


  def my_cameras
    # authorize :camera, :my_cameras?
    # Fetch cameras for the current user
    @cameras = Camera.where(user_id: current_user.id)
    authorize @cameras
  end

  def index
    @cameras = policy_scope(Camera).all
  end

  def show
    @camera = Camera.find(params[:id])
    # @cameras = Camera.all
    authorize @camera
  end

  def new
    @camera = Camera.new
    authorize @camera
  end

  def create
    # @camera = Camera.new(camera_params)
    # @camera.user = current_user
    @camera = current_user.cameras.create(camera_params)
    authorize @camera

    if @camera.save
      redirect_to @camera
    else
      render 'new'
    end
  end

  def edit
    @camera = Camera.find(params[:id])
    authorize @camera
  end

  def update
    @camera = Camera.find(params[:id])
    authorize @camera

    if @camera.update(camera_params)
      redirect_to @camera
    else
      render 'edit'
    end
  end

  def destroy
    @camera = Camera.find(params[:id])

    authorize @camera

    @camera.destroy

    redirect_to cameras_path, status: :see_other
  end

  private

  def camera_params
    params.require(:camera).permit(:brand, :model, :photo)
  end


  def set_camera
    @camera = Camera.find(params[:id])
  end




end
