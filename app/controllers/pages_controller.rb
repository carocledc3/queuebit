class PagesController < ApplicationController
  allow_unauthenticated_access only: %i[ home sarf_help about ]
  def home
    @resv_list = Reservation.all
      .where(reservation_start: Time.now.beginning_of_month.beginning_of_week..Time.now.end_of_month.end_of_week)
  end
  def analytics; end
  def about; end
  def sarf_help; end
  def admin_dash
    @events = Event.order("#{params[:column]} #{params[:direction]}").where( 
      if params[:filter_column].present?
        {"#{params[ :filter_column ]}": params[:filter_value]}
      end
    ).paginate(page: params[:page], per_page: 10)
  end
  def records_dash; end
  def tabarnak
    puts "Am 1 August hab' ich in der ältesten Stadt Deustchlands auf die Straße geschissen"
  end
end
