class PagesController < ApplicationController
  allow_unauthenticated_access only: %i[ home sarf_help about ]
  def home
    puts params
    @resv_list = Reservation.all.where(approved: true)
      .where(reservation_start: Time.now.beginning_of_month.beginning_of_week..Time.now.end_of_month.end_of_week).where(
        if params[:room_filter].present?
          { room_id: params[:room_filter].to_i }
        end
      )
    @rooms = Room.where.not(room_type_id: 16).or(Room.where.not(room_type_id: 15))
  end
  def analytics; end
  def about; end
  def sarf_help; end
  def admin_dash
    @events = Event.order("#{params[:column]} #{params[:direction]}").where(
      if params[:filter_column].present?
        { "#{params[:filter_column]}": params[:filter_value] }
      end
    ).paginate(page: params[:page], per_page: 10)
    @resv_list = Reservation.all.where(approved: true)
      .where(reservation_start: Time.now.beginning_of_month.beginning_of_week..Time.now.end_of_month.end_of_week).where(
        if params[:room_filter].present?
          { room_id: params[:room_filter].to_i }
        end
      )
    @rooms = Room.where.not(room_type_id: 16).or(Room.where.not(room_type_id: 15))
  end
  def records_dash
    @buildings = Building.order("#{params[:column]} #{params[:direction]}")
    @departments = Department.order("#{params[:column]} #{params[:direction]}")
    @employees = Employee.order("#{params[:column]} #{params[:direction]}")
    @events = Event.order("#{params[:column]} #{params[:direction]}")
    @event_types = EventType.order("#{params[:column]} #{params[:direction]}")
    @organisations = Organisation.order("#{params[:column]} #{params[:direction]}")
    @reservations = Reservation.order("#{params[:column]} #{params[:direction]}")
    @room_types = RoomType.order("#{params[:column]} #{params[:direction]}")
    @rooms = Room.order("#{params[:column]} #{params[:direction]}")
  end
  def tabarnak
    puts "Am 1 August hab' ich in der ältesten Stadt Deustchlands auf die Straße geschissen"
  end
end
