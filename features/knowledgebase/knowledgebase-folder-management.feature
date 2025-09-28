Feature: Folder Management (Details, Access, Move, Color, Delete)
  As a user
  I want to manage folder settings and lifecycle
  So that I can keep the Knowledgebase organized

  Background:
    Given I am an authenticated user
    And I am on the Knowledgebase page
    And a folder named "Project Docs" exists

  Scenario: View folder details
    When I open the folder "Project Docs"
    Then I should see the folder details for "Project Docs"

  Scenario: Manage access for folder (single and multiple groups)
    When I set access for folder "Project Docs" to teams/groups ["Design", "QA"]
    Then only teams/groups ["Design", "QA"] should have access to folder "Project Docs"

  Scenario: Move folder under another parent
    Given a folder named "Root Archive" exists
    When I move the folder "Project Docs" into folder "Root Archive"
    Then folder "Project Docs" should appear inside folder "Root Archive"

  Scenario: Set folder color
    When I set the folder color for "Project Docs" to "#0044CC"
    Then folder "Project Docs" should display with color "#0044CC"

  Scenario: Remove folder
    When I remove the folder "Project Docs"
    Then the folder "Project Docs" should not be visible in the Knowledgebase
