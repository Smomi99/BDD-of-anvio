Feature: User Sign-Up and Onboarding
  As a new user
  I want to securely create an account
  So that I can access the application and manage my account

  Scenario: New user signs up with standard credentials
    Given a new user is on the sign-up page
    When the user provides a valid email address, a name, and a strong password
    And the user submits the sign-up form
    Then the system creates a new user account
    And the system redirects the user to the payment plan selection page

  Scenario: New user signs up using a Google account
    Given a new user is on the sign-up page
    When the user chooses to sign up using a Google account
    And the user grants necessary permissions
    Then the system creates a new user account
    And the system redirects the user to the payment plan selection page

  Scenario: User selects a payment plan after sign-up
    Given the user has successfully signed up for an account
    And the user is on the payment plan selection page
    When the user selects a desired subscription plan
    And the user confirms the plan selection
    Then the system processes the plan selection
    And the system redirects the user to the user dashboard
