Given("I am logged in") do
    @user = User.create!(email: "test@example.com", password: "password")
    visit new_user_session_path
    fill_in "Email", with: "test@example.com"
    fill_in "Password", with: "password"
    click_button "Log in"
  end
  
  Given("I have an existing event") do
    @event = Event.create!(
      title: "Original Title",
      description: "Original Description",
      location: "Original Location",
      start_time: Time.now,
      end_time: Time.now + 2.hours,
      user: @user
    )
  end
  
  Given("I am on the edit event page") do
    visit edit_event_path(@event)
  end
  
  When("I update the event details") do
    find("input[name='event[title]']").set("Updated Title")
    find("textarea[name='event[description]']").set("Updated Description")
    find("input[name='event[location]']").set("Updated Location")
  end
  
  When("I submit the event form") do
    click_button "Update Event"
  end
  
  Then("I should see the event updated") do
    expect(page).to have_content("Updated Title")
    expect(page).to have_content("Updated Description")
    expect(page).to have_content("Updated Location")
  end
  