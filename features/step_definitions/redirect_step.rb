Given("I am on any page of the HiddenGems website") do
visit "/calendar"
end

When("I click the HiddenGems name in the top left corner") do |HiddenGems|
    find("a", text: "HiddenGems", match: :first).click
end

Then("I should be redirected to the homepage") do
    expect(page).to have_current_path("/", ignore_query: true)
end 

Then("I should be redirected to the homepage") do
    expect(page). to have_content("Wlecome to HiddenGems")
end
