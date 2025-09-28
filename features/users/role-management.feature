@users
@roles
Feature: Manage Roles and Permissions
  As an admin
  I want to create and edit roles with permissions
  So that access can be controlled across features

  Background:
    Given I am an authenticated admin
    And I am on the Roles page

  # Create New Role
  Scenario: Create a new role with preset "full access"
    When I click "Create New Role"
    And I set role name "Power User"
    And I set badge color "#2E86DE"
    And I choose permission preset "full access"
    And I save the role
    Then a role "Power User" should be created with preset "full access"

  Scenario: Create a new role with preset "modarator access"
    When I click "Create New Role"
    And I set role name "Forum Mod"
    And I set badge color "#00B894"
    And I choose permission preset "modarator access"
    And I save the role
    Then a role "Forum Mod" should be created with preset "modarator access"

  Scenario: Create a new role with preset "limited access"
    When I click "Create New Role"
    And I set role name "Viewer"
    And I set badge color "#A29BFE"
    And I choose permission preset "limited access"
    And I save the role
    Then a role "Viewer" should be created with preset "limited access"

  Scenario: Create a new role with "custom access" per feature
    When I click "Create New Role"
    And I set role name "Custom Analyst"
    And I set badge color "#F39C12"
    And I choose permission preset "custom access"
    And I set custom permissions:
      | feature       | create | update | delete |
      | Knowledgebase | yes    | yes    | no     |
      | Media         | yes    | no     | no     |
      | Courses       | no     | yes    | no     |
      | Survey        | no     | yes    | yes    |
    And I save the role
    Then a role "Custom Analyst" should be created with the specified custom permissions

  # Edit Existing Role
  Scenario: Edit an existing role’s name, badge, and preset
    Given a role "Viewer" exists
    When I open role "Viewer"
    And I change role name to "Viewer Plus"
    And I change badge color to "#6C5CE7"
    And I change permission preset to "limited access"
    And I save the role
    Then role "Viewer Plus" should be updated with the new badge and preset

  Scenario: Edit an existing role’s per-feature permissions
    Given a role "Custom Analyst" exists
    When I open role "Custom Analyst"
    And I set custom permissions:
      | feature       | create | update | delete |
      | Knowledgebase | yes    | yes    | yes    |
      | Media         | yes    | yes    | no     |
    And I save the role
    Then role "Custom Analyst" should reflect the updated per-feature permissions
