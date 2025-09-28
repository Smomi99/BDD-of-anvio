@survey
@responses
Feature: View Survey Responses
  As a user
  I want to see responses to my survey
  So that I can review the collected data

  Background:
    Given I am an authenticated user
    And a generated survey exists
    And I am on the survey overview page

  Scenario: Open survey responses
    When I click "Responses"
    Then I should see the survey response list or summary
