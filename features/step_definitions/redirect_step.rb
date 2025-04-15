# features/step_definitions/redirect_step.rb
Given('I am on the map page') do
    visit '/maps/nearby'
  end
  
  When('I click {string} in the top left corner') do |text|
    click_link text, class: 'navbar-brand'
  end
  
  Then('I should be redirected to the homepage') do
    expect(page).to have_current_path(root_path)
  end
  
  Then('I should see the homepage content') do
    expect(page).to have_content('Welcome to HiddenGems!')
  end