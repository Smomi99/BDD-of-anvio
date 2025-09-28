@courses
@lifecycle
Feature: Save and Publish Course
  As a user
  I want to save changes or publish the course
  So that my updates are persisted and the course is available to learners

  Background:
    Given I am an authenticated user
    And a generated course exists

  Scenario: Save all course changes
    Given I have edited info and steps
    When I click "Save Changes"
    Then my latest course changes should be saved

  Scenario: Publish the course
    Given the course is ready
    When I click "Publish"
    Then the course status should become "Published"
