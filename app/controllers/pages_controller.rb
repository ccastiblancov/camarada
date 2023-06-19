class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:home ]

  def home
    @cameras = Camera.all
  end

  def show
    @camera = Camera.find(params[:id])
  end

  def profile
    if user_signed_in?
      @user = current_user
    end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(user_params)
      redirect_to current_user_path
    else
      render :edit
    end
  end



  end



  private

  def user_params
    params.require(:user).permit(:name, :last_name, :photo)
  end



end
