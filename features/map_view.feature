Feature: View the map as User

  Scenario: Successful viewing of the map
    Given I am on the landing page 
    When I click the "Map" button
    Then I should be able to view the map

    