
Feature: Redirect to homepage with the website name
  As a user
  I want to be redirected to the homepage
  When I click "HiddenGems" in the top left corner
  So that I can quickly return to the main page

  Scenario: Clicking the HiddenGems name redirects to the homepage
    Given I am on the map page
    When I click "HiddenGems" in the top left corner
    Then I should be redirected to the homepage
    And I should see the homepage content