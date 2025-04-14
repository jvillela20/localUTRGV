class EventsController < ApplicationController
    before_action :authenticate_user! # If you're using Devise
    before_action :set_event, only: [:show, :edit, :update, :destroy]
  
    def new
      @event = Event.new
    end
  
    def create
      @event = current_user.events.build(event_params)
  
      if @event.save
        redirect_to @event, notice: 'Event was successfully created.'
      else
        render :new
      end
    end
  
    def show
    end
  
    def edit
    end
  
    def update
      if @event.update(event_params)
        redirect_to @event, notice: 'Event was successfully updated.'
      else
        render :edit
      end
    end
  
    def destroy
      @event.destroy
      redirect_to events_path, notice: 'Event was successfully deleted.'
    end
  
    private
  
    def set_event
      @event = Event.find(params[:id])
    end
  
    def event_params
      params.require(:event).permit(:title, :description, :start_time, :end_time, :location)
    end
  end
  