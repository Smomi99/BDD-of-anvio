@survey
@create
Feature: Create New Survey
  As a user
  I want to create a survey with configurable questions and user info
  So that I can collect structured responses

  Background:
    Given I am an authenticated user
    And I am on the Survey page

  Scenario Outline: Create a new survey with optional user info collection
    When I click "Create New Survey"
    And I enter Survey topic "<topic>"
    And I choose Types of Questions "<types>"
    And I set number of questions to <num_questions>
    And I "<user_info_toggle>" the "Get user info" option
    And I click "Generate Survey"
    Then a new survey should be generated
    And I should see share and preview options

    Examples:
      | topic             | types              | num_questions | user_info_toggle |
      | Customer Feedback | mcq,msq,true-false | 10            | enable           |
      | Product Discovery | mcq,short-answer   | 6             | disable          |

  Scenario: Enable user info and select fields
    When I click "Create New Survey"
    And I enter Survey topic "Event Registration"
    And I choose Types of Questions "mcq,short-answer"
    And I set number of questions to 5
    And I enable the "Get user info" option
    And I select user info fields "name,email,phone,gender,age,address"
    And I click "Generate Survey"
    Then a new survey should be generated with user info collection enabled
