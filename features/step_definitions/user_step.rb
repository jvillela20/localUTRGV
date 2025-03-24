Given("I am on the login page") do
    visit new_user_session_path # Modify this path according to your app
  end
  
  When("I enter valid login credentials") do
    fill_in "Email", with: "test@example.com"
    fill_in "Password", with: "password123"
    fill_in verified: true
  end
  
  When("I click the login button") do
    click_button "Log in"
  end
  
  Then("I should see the dashboard") do
    expect(page).to have_content("Welcome to your dashboard")
  end