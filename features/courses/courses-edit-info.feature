@courses
@edit_info
Feature: Edit Course Info
  As a user
  I want to edit course info
  So that the title, description, and images are accurate

  Background:
    Given I am an authenticated user
    And a generated course exists
    And I am on the course "Info" tab

  Scenario: Upload a course image
    When I upload an image file "cover.jpg"
    Then the image should appear in course info

  Scenario: Change course title and description
    When I change the course title to "Security Awareness 101"
    And I change the course description to "Intro to security concepts"
    And I click "Save"
    Then the course info should be updated

  Scenario: Save changes
    Given I have modified the course info
    When I click "Save"
    Then my changes should be persisted

  Scenario: Publish the course
    Given the course info is complete
    When I click "Publish"
    Then the course status should become "Published"
