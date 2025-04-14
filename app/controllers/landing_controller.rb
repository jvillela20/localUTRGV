# This is the controller for our landing page.
class LandingController < ApplicationController
    skip_before_action :require_authentication, only: [:index]
  
    def index
      @events = Event.where("date >= ?", Time.now).order(date: :asc)
    end
  end
  
