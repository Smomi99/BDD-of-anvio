@courses
@attachments
Feature: Add Attachments to Course
  As a user
  I want to attach files or knowledgebase items to a course
  So that learners have supporting materials

  Background:
    Given I am an authenticated user
    And a generated course exists
    And I am on the course "Attachments" section

  Scenario: Attach a local file to the course
    When I click "Add Attachment"
    And I upload file "policy.pdf"
    Then "policy.pdf" should appear in the course attachments list

  Scenario: Attach from Knowledgebase
    When I click "Add to Knowledgebase"
    And I select the knowledgebase item "Security Guidelines"
    Then "Security Guidelines" should appear in the course attachments list

  Scenario: Save attachment changes
    Given I have added attachments to the course
    When I click "Save Changes"
    Then the attachments should be saved with the course
