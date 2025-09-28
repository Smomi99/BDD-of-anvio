Feature: Knowledgebase Folders
  As a user
  I want to create and manage folders and nested folders
  So that I can organize content in the knowledgebase

  Background:
    Given I am an authenticated user
    And I am on the Knowledgebase page

  Scenario: Create a new folder
    When I create a new folder named "Project Docs"
    Then the folder "Project Docs" should be visible in the Knowledgebase

  Scenario: Create a nested folder
    Given a folder named "Project Docs" exists
    When I create a new folder "Designs" inside "Project Docs"
    Then the folder "Designs" should be nested under "Project Docs"

  Scenario: Open folder and view details
    Given a folder named "Project Docs" exists
    When I open the folder "Project Docs"
    Then I should see the folder details for "Project Docs"

  Scenario: Rename a folder
    Given a folder named "Project Docs" exists
    When I rename the folder "Project Docs" to "Archived Docs"
    Then the folder name should be "Archived Docs"

  Scenario: Move folder to another location
    Given folders "Designs" and "Project Docs" exist
    When I move folder "Designs" into folder "Project Docs"
    Then folder "Designs" should appear inside folder "Project Docs"

  Scenario: Manage folder access by teams and groups (single or multiple)
    Given a folder named "Project Docs" exists
    When I set access for folder "Project Docs" to teams/groups ["Design", "Engineering"]
    Then only teams/groups ["Design", "Engineering"] should have access to folder "Project Docs"

  Scenario: Set color on a folder
    Given a folder named "Project Docs" exists
    When I set the folder color to "Blue"
    Then the folder "Project Docs" should display with color "Blue"

  Scenario: Remove a folder
    Given a folder named "Archived Docs" exists
    When I remove folder "Archived Docs"
    Then folder "Archived Docs" should not be visible in the Knowledgebase

  Scenario: Toggle list and grid view inside a folder
    Given a folder named "Project Docs" exists
    And I open the folder "Project Docs"
    When I switch to list view
    Then the contents should be displayed in a list layout
    When I switch to grid view
    Then the contents should be displayed in a grid layout
