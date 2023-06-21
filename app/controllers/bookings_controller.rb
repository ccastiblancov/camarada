class BookingsController < ApplicationController
  before_action :set_booking, only: %i[show edit update destroy]


  def index
    @user_bookings = policy_scope(Camera)

  end

  def new
    @booking = Booking.new
    authorize @booking
  end

  def show
    @booking = Booking.find(params[:id])
    authorize @booking
  end

  def create
    # @user = current_user
    @booking = current_user.bookings.create(booking_params)
    authorize @booking
    if @booking.save
      redirect_to @booking
    else
      render 'new'
    end
  end

  def update
    @booking = Booking.find(params[:id])
    authorize @booking
    if @booking.update(booking_params)
      redirect_to @booking
    else
      render 'edit'
    end
  end

    def destroy
      @booking = Booking.find(params[:id])

      authorize @booking

      @booking.destroy

      redirect_to bookings_path, status: :see_other
    end


    private

    def booking_params
      params.require(:booking).permit(:date, :ending_date, :user_id, :camera_id)
    end


    def set_booking
      @booking = Booking.find(params[:id])
    end


  end
