Feature: User Login

  Scenario: Successful login
    Given I am on the login page
    When I enter valid login credentials
    Then I click the login button
    