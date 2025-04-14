class MapsController < ApplicationController
    allow_unauthenticated_access only: [:nearby]
  
    def nearby
      @maps = Map.all
    end
  end
  