@courses
@steps
Feature: Edit Steps and Chapters
  As a user
  I want to edit step titles and content
  So that the course flow is correct

  Background:
    Given I am an authenticated user
    And a generated course with steps exists
    And I am on the course "Steps" tab

  Scenario: Edit a step title
    When I select step 2
    And I change the step title to "Password Hygiene"
    And I click "Save"
    Then the step title should be updated

  Scenario: Edit a step content
    When I select step 2
    And I edit the content to "Use strong passwords and a password manager."
    And I click "Save"
    Then the step content should be updated

  Scenario: Generate topic content for a step
    When I select step 3
    And I click "Generate Content"
    Then generated content should appear for step 3

  Scenario: Open generated topic content
    When I select step 3
    And I open the generated content
    Then I should see the full generated content for step 3

  Scenario: Delete a topic (step)
    When I select step 4
    And I click "Delete Step"
    And I confirm deletion
    Then step 4 should be removed from the course
