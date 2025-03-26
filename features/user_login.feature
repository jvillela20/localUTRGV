Feature: User Login
  As a user
  I want to sign into the page
  So that I can access my account


  Scenario: Successful login
    Given I am on the login page
    When I enter valid login credentials
    Then I click the login button
    