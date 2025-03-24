Feature: User Login

  Scenario: Successful login
    Given I am on the login page
    When I enter valid login credentials
    And I click the login button
    Then I should see the dashboard