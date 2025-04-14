class DashboardController < ApplicationController
  before_action :require_authentication

  def index
    @event = Event.new
    @upcoming_events = Event.where("date >= ?", Time.now).order(date: :asc)
    @all_events = Event.order(created_at: :desc)
  end

  def create
    @event = Event.new(event_params)
    if @event.save
      redirect_to dashboard_path(anchor: 'events-section'), notice: "Event created successfully."
    else
      Rails.logger.error @event.errors.full_messages # ← this logs validation errors
      @upcoming_events = Event.where("date >= ?", Time.now).order(date: :asc)
      @all_events = Event.order(created_at: :desc)
      render :index, alert: "Failed to create event."
    end
  end
  
  private

  def event_params
    params.require(:event).permit(:title, :description, :date, :location, :category, :organizer, :image_url)
  end
end