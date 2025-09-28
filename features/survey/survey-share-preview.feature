@survey
@share
@preview
Feature: Share and Preview Survey
  As a user
  I want to preview the survey and share a public link
  So that participants can take the survey

  Background:
    Given I am an authenticated user
    And a generated survey exists
    And I am on the survey overview page

  Scenario: Preview survey
    When I click "Preview"
    Then I should see the survey in preview mode

  Scenario: Copy public share link
    When I click "Share"
    And I copy the public link
    Then the public link should be available on my clipboard
