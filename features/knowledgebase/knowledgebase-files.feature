Feature: Manage Uploaded Files
  As a user
  I want to view, download, rename, move, update, manage access, and version files
  So that I can maintain my knowledgebase effectively

  Background:
    Given I am an authenticated user
    And I am on the Knowledgebase page
    And folder "Project Docs" exists
    And a file "report.pdf" exists in folder "Project Docs"

  Scenario: View and download a file
    When I open the file "report.pdf"
    Then I should see the file viewer
    And I should see file details for "report.pdf"
    And I can download the file

  Scenario: Rename a file
    When I rename the file "report.pdf" to "final_report.pdf"
    Then the file name should be "final_report.pdf"

  Scenario: Move file to another folder
    Given folder "Archived Docs" exists
    When I move the file "report.pdf" to folder "Archived Docs"
    Then the file "report.pdf" should be in folder "Archived Docs"

  Scenario: Manage file access by teams and groups (single or multiple)
    When I set access on file "report.pdf" to teams/groups ["Team A", "Team B"]
    Then only teams/groups ["Team A", "Team B"] should have access to file "report.pdf"

  Scenario: Update a file (new upload, AI name, description, access, tags)
    When I upload a new version for file "report.pdf"
    And I generate a file name using AI
    And I set the file description to "Quarterly financials"
    And I set access to teams/groups ["Finance"]
    And I set tags ["q1", "finance"]
    Then a new version should be created for file "report.pdf"
    And the file should reflect the updated metadata

  Scenario: Version history and restore
    Given the file "report.pdf" has multiple versions
    When I open the version history for file "report.pdf"
    And I restore version #1
    Then file "report.pdf" should reflect the content from version #1
