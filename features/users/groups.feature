@users
@groups
Feature: Create Groups and Manage Membership
  As an admin
  I want to create groups and move users into groups
  So that I can organize users effectively

  Background:
    Given I am an authenticated admin
    And I am on the Groups tab

  Scenario: Create a new group
    When I enter group name "Design Team"
    And I click "Create"
    Then a group named "Design Team" should appear in the groups list

  Scenario: Move a user into a single group
    Given a user "alice@example.com" exists
    And a group "Design Team" exists
    When I move user "alice@example.com" to group "Design Team"
    Then user "alice@example.com" should belong to group "Design Team"

  Scenario: Move a user into multiple groups
    Given a user "bob@example.com" exists
    And groups "QA Team" and "Engineering" exist
    When I add user "bob@example.com" to groups ["QA Team","Engineering"]
    Then user "bob@example.com" should belong to groups ["QA Team","Engineering"]

  Scenario: Delete a user
    Given a user "charlie@example.com" exists
    When I delete user "charlie@example.com"
    Then "charlie@example.com" should no longer appear in the users list
