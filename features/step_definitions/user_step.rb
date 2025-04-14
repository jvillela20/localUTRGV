Given("I am on the login page") do
    visit login_path 
  end
  
  When("I enter valid login credentials") do
    fill_in "email_address", with: "one@example.com"
    fill_in "password", with: "password123"
    click_button "Sign In"
  end
  
  When("I click the login button") do
    click_button "Sign In"
  end
  
  
