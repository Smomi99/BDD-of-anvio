Feature: User Login and Authentication
  As an existing user
  I want to securely log in
  So that I can access my account and use the application features

  Scenario: Existing user logs in with valid credentials
    Given an existing user has an active account
    And the user is on the login page
    When the user provides a registered email address and a correct password
    And the user submits the login form
    Then the system authenticates the user
    And the system redirects the user to the user dashboard

  Scenario: Existing user logs in using a Google account
    Given an existing user has an active account
    And the user is on the login page
    When the user chooses to log in using a Google account
    And the user grants necessary permissions
    Then the system authenticates the user
    And the system redirects the user to the user dashboard
