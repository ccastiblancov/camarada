class BookingsController < ApplicationController
  before_action :set_camera, only: %i[show edit update destroy]

  def new
    @booking = Booking.new
    authorize @booking
  end

  def show
    @booking = Booking.find(params[:id])
    authorize @booking
  end

  def create
    user.present?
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

    def destroy
      @booking = Booking.find(params[:id])

      authorize @booking

      @booking.destroy

      redirect_to bookings_path, status: :see_other
    end


    private

    def booking_params
      params.require(:booking).permit(:date, :ending_date)
    end


    def set_booking
      @booking = Booking.find(params[:id])
    end


  end







end
