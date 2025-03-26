Given("I am on the login page") do
    visit login_path # Modify this path according to your app
  end
  
  When("I enter valid login credentials") do
    fill_in "email_address", with: "test@example.com"
    fill_in "password", with: "password123"
    click_button "Sign in"
  end

  
  When("I click the login button") do
    click_button "Sign in"
  end
  
  Then("I should see the landing page") do
    
  end

  