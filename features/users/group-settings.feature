@users
@groups
@settings
Feature: Group Settings (Rename and Remove)
  As an admin
  I want to rename or remove groups
  So that I can maintain correct group structures

  Background:
    Given I am an authenticated admin
    And I am on the Groups tab
    And a group "Temp Group" exists

  Scenario: Rename a group
    When I open settings for group "Temp Group"
    And I rename the group to "Core Team"
    Then a group named "Core Team" should appear in the groups list

  Scenario: Remove a group
    When I open settings for group "Temp Group"
    And I click "Remove Group"
    And I confirm the removal
    Then "Temp Group" should no longer appear in the groups list
