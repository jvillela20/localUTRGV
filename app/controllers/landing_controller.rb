# This is the controller for our landing page.
class LandingController < ApplicationController
    skip_before_action :require_authentication, only: [:index]

    def index
    end
end
