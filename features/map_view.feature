
Feature: View the map as User
  As a user
  I want to click the Map link
  So that I can see the map page

  Scenario: Successful redirection to the map page
    Given I am on the landing page
    When I click the "Map" link
    Then I should be redirected to the map page
    And I should see the map container