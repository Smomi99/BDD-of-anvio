@survey
@import
@export
Feature: Import and Export Survey Questions
  As a user
  I want to export or import survey questions
  So that I can reuse or update my survey quickly

  Background:
    Given I am an authenticated user
    And a generated survey exists
    And I am on the survey overview page

  Scenario: Export survey questions
    When I click "Export Questions"
    Then a questions file should be downloaded

  Scenario: Import survey questions
    When I click "Import Questions"
    And I upload a questions file
    Then the survey questions should be updated with the imported content
