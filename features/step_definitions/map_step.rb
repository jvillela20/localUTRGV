Given("I am on the landing page") do
  visit root_path
end

When("I click on the Map button") do |button_text|
  click_link_or_button button_text
end

Then("I should be able to view the Map") do
  expect(page).to have_current_path(nearby_maps_path, ignore_query: true)
  expect(page).to have_selector("#map") # Ensure the map container is present
  expect(page).to have_content("Discover Nearby Events") # Check for map-related content
end