require 'rails_helper'

RSpec.describe "Maps", type: :request do
  describe "GET /maps/nearby" do
    it "returns a successful response" do
      get nearby_maps_path
      expect(response).to have_http_status(:ok)
    end

    it "renders the nearby map template or contains the map container" do
      get nearby_maps_path
      expect(response.body).to include("map") # Adjust this if you have a specific HTML element like <div id="map-container">
    end
  end
end
