# features/step_definitions/map_step.rb
Given('I am on the landing page') do
  visit root_path
end

When('I click the {string} link') do |link_text|
  click_link link_text
end

Then('I should be redirected to the map page') do
  expect(page).to have_current_path('/maps/nearby')
end

Then('I should see the map container') do
  expect(page).to have_css('#map')
end