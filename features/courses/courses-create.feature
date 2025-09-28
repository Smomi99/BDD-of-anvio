@courses
@create
Feature: Create New Course
  As a user
  I want to create a course (Onboarding, Training, Tutorials)
  So that learners can follow structured steps

  Background:
    Given I am an authenticated user
    And I am on the Courses page

  Scenario Outline: Create a new course with KB relevance toggle
    When I click "Create New Course"
    And I choose course type "<type>"
    And I enter topic "<topic>"
    And I enter subject "<subject>"
    And I set audience "<audience>"
    And I set number of steps to <steps>
    And I "<kb_toggle>" the "Relevant Knowledgebase" option
    And I click "Generate Course"
    Then the course should be generated with <steps> steps
    And I should see the course overview

    Examples:
      | type       | topic                | subject        | audience      | steps | kb_toggle |
      | onboarding | New Employee Onboard | Company Basics | New Joiners   | 5     | enable    |
      | training   | Security Awareness   | IT Security    | All Employees | 6     | disable   |
      | tutorials  | Using The Dashboard  | App Tutorials  | End Users     | 4     | enable    |
