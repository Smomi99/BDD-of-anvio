@users
@invite
Feature: Invite Users
  As an admin
  I want to invite users with specific roles
  So that they can access the workspace appropriately

  Background:
    Given I am an authenticated admin
    And I am on the Users tab

  Scenario Outline: Invite a user with a role
    When I click "Invite User"
    And I enter email "<email>"
    And I select role "<role>"
    And I send the invitation
    Then the user "<email>" should appear in the users list with status "invited" and role "<role>"

    Examples:
      | email           | role       |
      | owner@acme.com  | owner      |
      | sadmin@acme.com | superAdmin |
      | admin@acme.com  | admin      |
      | mod@acme.com    | modarator  |
      | guest@acme.com  | guest      |
