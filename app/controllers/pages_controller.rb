class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:home ]

  def home
    @cameras = Camera.all
  end

  def profile
    if user_signed_in?
      @user = current_user
    end
  end

  def edit
    @user = current_user
  end

  def update
    @user.save
  end



  def show

  end




  private

  def user_params
    params.require(:user).permit(:name, :last_name, :photo)
  end



end
